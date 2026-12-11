import Foundation
import FoundationModels

// MARK: - Edit-list output schema
//
// The third schema, and the structurally different one. The first two ask the
// model to regenerate the whole sentence, which is exactly why words vanish:
// nothing requires the output to contain the input. Here the model only names
// edits, the app copies the original and substitutes what was named, and an
// edit whose `wrong` string is not literally in the input is rejected before
// it lands. Deletion and truncation are impossible by construction, not by
// instruction.

@available(macOS 26.0, *)
@Generable
struct EditList {
    @Guide(description: "One entry per genuine error in the text. Empty if the text is already correct.")
    var edits: [TextEdit]
}

@available(macOS 26.0, *)
@Generable
struct TextEdit {
    @Guide(description: "The exact word or phrase as it appears in the input, copied verbatim.")
    var wrong: String
    @Guide(description: "What it should be replaced with.")
    var right: String
}

// MARK: - Applying edits
//
// This is where the safety lives. The rules, and why:
//
//  * `wrong` empty, `right` empty, or `wrong == right` — rejected. An empty
//    `right` is a deletion in disguise, which is the failure this schema
//    exists to eliminate.
//  * `wrong` must occur in the input with word boundaries: where `wrong`
//    starts or ends with a letter/digit, the neighbouring input character
//    must not be one. Without this, an edit `in -> on` fires inside "wining"
//    and corrupts a word the model never named. Edges that are already
//    punctuation (e.g. `wrong: "- arguable."`) carry their own boundary.
//  * Multiple matches: an edit fires once, at its leftmost not-yet-consumed
//    match. If the same mistake appears twice the model must emit the edit
//    twice; the cursor makes the second application land on the second
//    occurrence. Leftmost-first is the only deterministic choice available
//    when the model gives us no position.
//  * Overlaps: edits are sorted by first-match position and applied left to
//    right with a cursor over the ORIGINAL string. An edit whose only match
//    starts before the cursor overlaps something already applied and is
//    rejected. Matching never looks at substituted text, so a substitution
//    cannot cascade into another edit's output.
struct AppliedEdits {
    let text: String
    /// Edits the model proposed.
    let proposed: Int
    /// Edits that survived validation and landed.
    let applied: Int
}

enum EditApplier {
    static func apply(_ edits: [TextEdit], to input: String) -> AppliedEdits {
        let chars = Array(input)

        // Validate, and find each edit's leftmost boundary match.
        var candidates: [(edit: TextEdit, firstMatch: Int)] = []
        for edit in edits {
            guard !edit.wrong.isEmpty, !edit.right.isEmpty, edit.wrong != edit.right,
                  let at = firstMatch(of: Array(edit.wrong), in: chars, from: 0)
            else { continue }
            candidates.append((edit, at))
        }
        // Stable sort by position, so out-of-reading-order emission does not
        // make an earlier-in-text edit unreachable behind the cursor.
        candidates.sort { $0.firstMatch < $1.firstMatch }

        var out: [Character] = []
        var cursor = 0
        var applied = 0
        for (edit, _) in candidates {
            let wrong = Array(edit.wrong)
            // Re-search from the cursor rather than trusting firstMatch: a
            // duplicate edit's first match may already be consumed, and its
            // real target is the next occurrence.
            guard let start = firstMatch(of: wrong, in: chars, from: cursor) else { continue }
            out.append(contentsOf: chars[cursor..<start])
            out.append(contentsOf: edit.right)
            cursor = start + wrong.count
            applied += 1
        }
        out.append(contentsOf: chars[cursor...])
        return AppliedEdits(text: String(out), proposed: edits.count, applied: applied)
    }

    private static func isWordChar(_ c: Character) -> Bool { c.isLetter || c.isNumber }

    /// Leftmost occurrence of `pattern` at index >= `from`, honouring word
    /// boundaries on any pattern edge that is itself a letter/digit.
    private static func firstMatch(of pattern: [Character], in chars: [Character], from: Int) -> Int? {
        guard !pattern.isEmpty, from + pattern.count <= chars.count else { return nil }
        for start in from...(chars.count - pattern.count) {
            guard Array(chars[start..<start + pattern.count]) == pattern else { continue }
            if isWordChar(pattern[0]), start > 0, isWordChar(chars[start - 1]) { continue }
            let end = start + pattern.count
            if isWordChar(pattern[pattern.count - 1]), end < chars.count, isWordChar(chars[end]) { continue }
            return start
        }
        return nil
    }
}

// MARK: - Edit-level majority voting
//
// arXiv 2605.13624: sample k candidates at high temperature, extract the edit
// set from each, keep only edits appearing at least tau times, apply those.
// The disagreement IS the signal — an edit that shows up in 2 of 8 samples is
// exactly the over-correction or wrong-fix you should not trust, because a
// real error gets the same fix in nearly every sample.
//
// Voting is done over word-index edits derived by diffing each sample's text
// against the input with the same `align` the scorer uses — one alignment,
// not two. That makes voting shape-agnostic: an edit-list candidate's samples
// are first materialised to text through EditApplier (keeping its safety),
// then treated identically to a plain-text candidate's.

/// One word-level edit, keyed by position so the same word wrong in two
/// places votes as two separate edits.
struct VoteEdit: Hashable {
    let index: Int
    let wrong: String
    let right: String
}

enum Voting {
    /// The edit set of one sample: every input word the sample replaced.
    /// A `.deleted` fate is dropped rather than voted on — deletions are the
    /// failure being eliminated, so they never become a candidate edit no
    /// matter how many samples agree. Pure insertions are likewise ignored;
    /// `align` gives them no input position to apply at (an appended full
    /// stop is not an insertion — punctuation welds to its word, so it
    /// arrives as `.replaced` on the final word).
    static func deriveEdits(input: [String], output: String) -> Set<VoteEdit> {
        let (fates, _) = align(input, words(output))
        var edits: Set<VoteEdit> = []
        for (i, fate) in fates.enumerated() {
            if case .replaced(let r) = fate {
                edits.insert(VoteEdit(index: i, wrong: input[i], right: r))
            }
        }
        return edits
    }

    /// Keep edits appearing in at least `tau` sample sets. When two surviving
    /// edits disagree about the same word, the more frequent wins; an exact
    /// tie means the samples are split and both are dropped — the
    /// conservative reading, since an edit we cannot settle is an edit we do
    /// not paste over the user's text.
    static func vote(sets: [Set<VoteEdit>], tau: Int) -> (winners: [VoteEdit], proposed: Int) {
        var counts: [VoteEdit: Int] = [:]
        for set in sets {
            for edit in set { counts[edit, default: 0] += 1 }
        }
        var byIndex: [Int: [(VoteEdit, Int)]] = [:]
        for (edit, n) in counts where n >= tau {
            byIndex[edit.index, default: []].append((edit, n))
        }
        var winners: [VoteEdit] = []
        for (_, contenders) in byIndex {
            let best = contenders.map(\.1).max()!
            let top = contenders.filter { $0.1 == best }
            if top.count == 1 { winners.append(top[0].0) }
        }
        return (winners.sorted { $0.index < $1.index }, counts.count)
    }

    /// Substitute the winning edits into the input word by word, preserving
    /// the original inter-word whitespace (line breaks in formatting inputs
    /// must survive; a plain join-with-spaces would flatten them). Tokenises
    /// on `isWhitespace`, the same split `words()` uses, so the indices from
    /// `align` land on the same tokens.
    static func apply(winners: [VoteEdit], to input: String) -> String {
        var tokens: [String] = []
        var separators: [String] = []  // separators[i] precedes tokens[i]
        var word = ""
        var sep = ""
        for c in input {
            if c.isWhitespace {
                if !word.isEmpty { tokens.append(word); word = "" }
                sep.append(c)
            } else {
                if word.isEmpty { separators.append(sep); sep = "" }
                word.append(c)
            }
        }
        if !word.isEmpty { tokens.append(word) }

        let byIndex = Dictionary(uniqueKeysWithValues: winners.map { ($0.index, $0.right) })
        var result = ""
        for (i, token) in tokens.enumerated() {
            result += separators[i]
            result += byIndex[i] ?? token
        }
        result += sep  // trailing whitespace, if any
        return result
    }
}
