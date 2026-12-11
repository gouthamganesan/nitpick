#!/usr/bin/env python3
"""Apply Goutham's terminal-punctuation policy to every fixture reference.

Policy, decided 2026-08-16: a reference that reads as a complete sentence ends
with a full stop, and one phrased as a question ends with a question mark.
Deliberate fragments, one-word replies, commit messages, headings, table rows
and code do not.

The previous answer key had 177 of 261 references ending bare, which encoded
"chat messages don't take full stops" as fact when it was only an assumption.
That is the same failure that voided the Tanglish comparison.

Run with --write to apply; default is a dry run printing the diff.
"""

import json
import glob
import re
import sys

WRITE = '--write' in sys.argv

# Phrased as a question: a wh-word or an inverted auxiliary at the start.
QUESTION = re.compile(
    r'^(what|why|when|where|who|whom|whose|which|how|'
    r'is|are|was|were|do|does|did|can|could|should|would|will|shall|'
    r'have|has|had|any|anyone|anybody)\b', re.I)

TERMINAL = '.?!:;'
# Lines that are structure rather than prose.
STRUCTURAL = re.compile(r'^\s*(#{1,6}\s|\||```|>\s*$)')
BULLET = re.compile(r'^(\s*[-*+]\s+)(.*)$')


COMMIT_PREFIX = re.compile(
    r'^(fix|feat|chore|refactor|docs|test|perf|build|ci|style|revert)(\([^)]*\))?:\s', re.I)


def is_fragment(text, fixture):
    """Deliberate style that must stay bare."""
    note = (fixture.get('note') or '').lower()
    # Any note mentioning a commit — the wording varies ("commit message",
    # "commit format"), and matching only one phrasing let sty-110 slip through.
    if 'commit' in note:
        return True
    if COMMIT_PREFIX.match(text):
        return True
    words = text.split()
    if len(words) <= 2:
        return True
    # An ALL-CAPS or key-like label, e.g. "BUILD-42"
    if len(words) <= 3 and not any(w[0].islower() for w in words if w[:1].isalpha()):
        return True
    return False


def punctuate_line(line, fixture, input_line=None):
    if not line.strip() or STRUCTURAL.match(line):
        return line

    prefix = ''
    m = BULLET.match(line)
    if m:
        prefix, line = m.group(1), m.group(2)
        if not line.strip():
            return prefix + line

    stripped = line.rstrip()
    if not stripped or stripped[-1] in TERMINAL:
        return prefix + line
    # Already ends in a closing bracket/quote after punctuation, or is code.
    if stripped.endswith('`') or stripped.endswith('```'):
        return prefix + line
    if is_fragment(stripped, fixture):
        return prefix + line

    # Only the FINAL sentence decides the mark. "What is the ETA? Merchants are
    # asking and I don't have an answer" opens as a question and closes as a
    # statement, and it is the closing clause that takes the terminal mark.
    last = re.split(r'(?<=[.?!])\s+', stripped)[-1]
    body = re.sub(r'^[\W_]+', '', last)
    asks = bool(QUESTION.match(body))
    return prefix + stripped + ('?' if asks else '.')


def punctuate(reference, fixture, source_input):
    ref_lines = reference.split('\n')
    in_lines = source_input.split('\n')
    out = []
    for i, line in enumerate(ref_lines):
        out.append(punctuate_line(line, fixture,
                                  in_lines[i] if i < len(in_lines) else None))
    return '\n'.join(out)


changed, reclassified = [], []
for path in sorted(glob.glob('fixtures/*.json')):
    data = json.load(open(path))
    dirty = False
    for fx in data:
        new_ref = punctuate(fx['reference'], fx, fx['input'])
        if new_ref == fx['reference']:
            continue
        changed.append((fx['id'], fx['kind'], fx['reference'], new_ref))
        fx['reference'] = new_ref
        dirty = True
        # A "clean" fixture whose reference just changed was never clean: the
        # missing terminal mark is a real error under the new policy.
        if fx['kind'] == 'clean':
            fx['kind'] = 'punctuation'
            note = fx.get('note')
            fx['note'] = ((note + ' ') if note else '') + \
                'Reclassified from clean 2026-08-16: missing terminal punctuation is an error.'
            reclassified.append(fx['id'])
    if dirty and WRITE:
        with open(path, 'w') as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
            f.write('\n')

print(f'references changed: {len(changed)}')
print(f'clean -> punctuation: {len(reclassified)}\n')
for fid, kind, old, new in changed:
    if '\n' in old:
        print(f'  {fid} [{kind}] multiline:')
        for a, b in zip(old.split('\n'), new.split('\n')):
            if a != b:
                print(f'      - {a}\n      + {b}')
    else:
        print(f'  {fid} [{kind}]\n      - {old}\n      + {new}')
print('\n(dry run — pass --write to apply)' if not WRITE else '\nWRITTEN')
