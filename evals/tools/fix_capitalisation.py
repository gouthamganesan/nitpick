#!/usr/bin/env python3
"""Apply Goutham's capitalisation ruling to every fixture reference.

Decided 2026-08-16: sentence openers are capitalised. He wants proper
capitalisation, so a lowercase sentence start is an error the tool should fix.

This resolves a contradiction I created. I hand-wrote 61 fixtures whose
references capitalise, then briefed an agent to generate 200 more with the
instruction "lowercase starts are never fixed". 26 said do, 152 said don't, in
one answer key. The app session measured the cost: implementing capitalisation
scored 157 -> 58 against the majority half, which looked like evidence that
capitalisation was wrong and was really evidence that the exam disagreed with
itself.

Run with --write to apply; default is a dry run.
"""

import json
import glob
import re
import sys

WRITE = '--write' in sys.argv

# Openers that stay lowercase: conventional abbreviations, and anything that is
# a handle, a path or code rather than a word.
LOWER_OK = {'tl;dr', 'tl;dr:', 'tldr', 'iirc', 'fyi', 'afaik', 'wrt', 'eg', 'ie'}
PROTECTED_START = re.compile(r'^\s*(@|`|https?://|www\.|/|\||#|>|\*|-\s)')


def cap_first(text):
    """Capitalise the first letter of each sentence, leaving everything else."""
    if PROTECTED_START.match(text):
        return text
    first_word = re.match(r'\s*([^\s]+)', text)
    if first_word and first_word.group(1).lower().rstrip(':') in LOWER_OK:
        head_done = True
    else:
        head_done = False

    out = list(text)
    # Sentence starts: position 0, and after . ? ! followed by whitespace.
    starts = []
    if not head_done:
        starts.append(0)
    for m in re.finditer(r'[.?!]\s+', text):
        starts.append(m.end())

    for s in starts:
        i = s
        while i < len(out) and not out[i].isalpha():
            # Skip leading punctuation/emoji, but stop at a protected opener.
            if out[i] in '@`/|#>*':
                i = len(out)
                break
            i += 1
        if i < len(out) and out[i].islower():
            # Do not touch a word that is a deliberate lowercase abbreviation.
            tail = ''.join(out[i:]).split()[0].lower().rstrip(':.,')
            if tail in LOWER_OK:
                continue
            out[i] = out[i].upper()
    return ''.join(out)


changed, reclassified = [], []
for path in sorted(glob.glob('fixtures/*.json') + glob.glob('fixtures/smoke/*.json')):
    data = json.load(open(path))
    dirty = False
    for fx in data:
        new = cap_first(fx['reference'])
        if new == fx['reference']:
            continue
        changed.append((fx['id'], fx['kind'], fx['reference'][:58], new[:58]))
        fx['reference'] = new
        dirty = True
        if fx['kind'] == 'clean':
            fx['kind'] = 'punctuation'
            note = fx.get('note')
            fx['note'] = ((note + ' ') if note else '') + \
                'Reclassified from clean 2026-08-16: a lowercase sentence opener is an error.'
            reclassified.append(fx['id'])
    if dirty and WRITE:
        with open(path, 'w') as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
            f.write('\n')

print(f'references capitalised: {len(changed)}')
print(f'clean -> punctuation:   {len(reclassified)}\n')
for fid, kind, old, new in changed[:18]:
    print(f'  {fid:13} [{kind}]\n      - {old}\n      + {new}')
if len(changed) > 18:
    print(f'  ... and {len(changed) - 18} more')
print('\n(dry run — pass --write to apply)' if not WRITE else '\nWRITTEN')
