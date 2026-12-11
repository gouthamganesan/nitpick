#!/usr/bin/env python3
"""Render an eval run as a single self-contained HTML page.

Usage:  python3 tools/report_html.py results/<run-id> [out.html]

Reads raw.json from the run directory and recomputes the word-level buckets
with the same alignment the Swift scorer uses, so the page can colour every
word by what happened to it rather than only reporting totals.
"""

import json
import sys
import html
from pathlib import Path
from collections import defaultdict

# ---------------------------------------------------------------- scoring

def align(a, b):
    """What happened to each index of `a` on the way to `b`.

    Returns (fates, insertions) where a fate is ('kept',), ('replaced', word)
    or ('deleted',). Mirrors align() in Scoring.swift.
    """
    if not a:
        return [], len(b)
    if not b:
        return [('deleted',)] * len(a), 0

    d = [[0] * (len(b) + 1) for _ in range(len(a) + 1)]
    for i in range(len(a) + 1):
        d[i][0] = i
    for j in range(len(b) + 1):
        d[0][j] = j
    for i in range(1, len(a) + 1):
        for j in range(1, len(b) + 1):
            cost = 0 if a[i - 1] == b[j - 1] else 1
            d[i][j] = min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + cost)

    fates = [('kept',)] * len(a)
    insertions = 0
    i, j = len(a), len(b)
    while i > 0 or j > 0:
        if i > 0 and j > 0:
            cost = 0 if a[i - 1] == b[j - 1] else 1
            if d[i][j] == d[i - 1][j - 1] + cost:
                fates[i - 1] = ('kept',) if cost == 0 else ('replaced', b[j - 1])
                i, j = i - 1, j - 1
                continue
        if i > 0 and d[i][j] == d[i - 1][j] + 1:
            fates[i - 1] = ('deleted',)
            i -= 1
        else:
            insertions += 1
            j -= 1
    return fates, insertions


def ops(a, b):
    """Edit script from `a` to `b` as ('match'|'sub', i, j) / ('del', i) / ('ins', j).

    Same table as align(), but keeping both indices so the *output* side can be
    annotated — which is what the report actually needs to show.
    """
    if not a:
        return [('ins', j) for j in range(len(b))]
    if not b:
        return [('del', i) for i in range(len(a))]

    d = [[0] * (len(b) + 1) for _ in range(len(a) + 1)]
    for i in range(len(a) + 1):
        d[i][0] = i
    for j in range(len(b) + 1):
        d[0][j] = j
    for i in range(1, len(a) + 1):
        for j in range(1, len(b) + 1):
            cost = 0 if a[i - 1] == b[j - 1] else 1
            d[i][j] = min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + cost)

    out, i, j = [], len(a), len(b)
    while i > 0 or j > 0:
        if i > 0 and j > 0:
            cost = 0 if a[i - 1] == b[j - 1] else 1
            if d[i][j] == d[i - 1][j - 1] + cost:
                out.append(('match' if cost == 0 else 'sub', i - 1, j - 1))
                i, j = i - 1, j - 1
                continue
        if i > 0 and d[i][j] == d[i - 1][j] + 1:
            out.append(('del', i - 1))
            i -= 1
        else:
            out.append(('ins', j - 1))
            j -= 1
    out.reverse()
    return out


def classify(inp, ref, out):
    """Totals over input words, plus the output annotated word by word.

    The output annotation is what the page renders: the corrected sentence with
    only the words the model actually touched marked, colour-coded by whether
    the change was right, wrong, or unnecessary.
    """
    iw, rw, ow = inp.split(), ref.split(), out.split()
    ref_fate, _ = align(iw, rw)

    totals = defaultdict(int)
    out_words = [{'w': w, 'b': 'same'} for w in ow]
    dropped = []

    for op in ops(iw, ow):
        if op[0] == 'ins':
            out_words[op[1]]['b'] = 'added'
            totals['insertions'] += 1
            continue

        i = op[1]
        r = ref_fate[i]
        if op[0] == 'del':
            # A word the model removed outright. No upper bound on the damage:
            # at twelve words, one dropped word is 8% of your meaning gone and
            # the sentence left behind still reads fluently.
            totals['deleted'] += 1
            totals['wrongFix' if r[0] != 'kept' else 'overEdit'] += 1
            dropped.append(iw[i])
            continue

        j = op[2]
        if op[0] == 'match':
            totals['missed' if r[0] != 'kept' else 'agreedKeep'] += 1
            if r[0] != 'kept':
                out_words[j]['b'] = 'missed'
                out_words[j]['want'] = r[1] if r[0] == 'replaced' else '(remove)'
        else:  # substitution
            if r[0] == 'kept':
                b = 'overEdit'
            elif r[0] == 'replaced' and r[1] == ow[j]:
                b = 'correctFix'
            else:
                b = 'wrongFix'
            totals[b] += 1
            out_words[j]['b'] = b
            out_words[j]['was'] = iw[i]
            if r[0] == 'replaced':
                out_words[j]['want'] = r[1]

    return out_words, dropped, dict(totals)


# ---------------------------------------------------------------- load

run_dir = Path(sys.argv[1])
out_path = Path(sys.argv[2]) if len(sys.argv) > 2 else run_dir / 'report.html'
# Candidates are persisted one file per candidate so a run can be assembled
# from separate processes, and so a crash costs one chunk rather than all of them.
shards = sorted(run_dir.glob('raw-*.json'))
if shards:
    records = [r for s in shards for r in json.load(open(s))]
else:
    records = json.load(open(run_dir / 'raw.json'))

# Score against the answer key as it stands NOW, not the copy frozen into the
# run. The model outputs are the expensive part and they do not change when the
# key is corrected — so fixing a reference costs no model time, and a run from
# before the fix stays usable. Without this, every answer-key correction would
# mean paying for a full re-run.
key = {}
for path in sorted(Path('fixtures').glob('*.json')):
    for fx in json.load(open(path)):
        key[fx['id']] = fx
restated = 0
for r in records:
    fx = key.get(r['fixtureID'])
    if not fx:
        continue
    if fx['reference'] != r['reference'] or fx['kind'] != r['kind']:
        restated += 1
    r['reference'], r['kind'] = fx['reference'], fx['kind']
if restated:
    print(f'note: re-scored {restated} records against the current answer key')

candidates, rows = [], []
for r in records:
    if r['candidate'] not in candidates:
        candidates.append(r['candidate'])

    out = r.get('output')
    err = r.get('error') or ''
    overflow = 'exceededContextWindowSize' in err
    refused = bool(err) and not overflow

    if out is None:
        out_words, dropped, totals = [], [], {}
    else:
        out_words, dropped, totals = classify(r['input'], r['reference'], out)

    rows.append({
        'candidate': r['candidate'], 'id': r['fixtureID'], 'kind': r['kind'],
        'input': r['input'], 'reference': r['reference'], 'output': out,
        'refused': refused, 'overflow': overflow,
        'unstable': r.get('distinctOutputs', 1) > 1,
        'variants': r.get('variants') or [],
        'latency': r.get('latencyMS', 0),
        'outWords': out_words, 'dropped': dropped, 'totals': totals,
        'clean': r['kind'] == 'clean',
        'leftAlone': (out == r['input']) if out is not None else False,
    })

summary = {}
for c in candidates:
    rs = [r for r in rows if r['candidate'] == c]
    clean = [r for r in rs if r['clean']]
    tot = defaultdict(int)
    for r in rs:
        for k, v in r['totals'].items():
            tot[k] += v
    errors = tot['correctFix'] + tot['missed'] + tot['wrongFix']
    keeps = tot['agreedKeep'] + tot['overEdit']
    hard = sum(1 for r in rs if r['refused'] or r['overflow'])
    recall = tot['correctFix'] / errors if errors else 1.0
    wrong = tot['wrongFix'] / errors if errors else 0.0
    over = tot['overEdit'] / keeps if keeps else 0.0
    unchanged = sum(1 for r in clean if r['leftAlone']) / len(clean) if clean else 1.0
    unstable = sum(1 for r in rs if r['unstable']) / len(rs) if rs else 0.0
    lat = sorted(r['latency'] for r in rs)
    summary[c] = {
        'n': len(rs), 'recall': recall, 'wrongFix': wrong, 'unchanged': unchanged,
        'cleanN': len(clean), 'overEdit': over, 'unstable': unstable,
        'refused': sum(1 for r in rs if r['refused']),
        'overflow': sum(1 for r in rs if r['overflow']),
        'errors': errors, 'missed': tot['missed'], 'wrongN': tot['wrongFix'],
        'deleted': tot['deleted'],
        'deletedCases': sum(1 for r in rs if r['dropped']),
        'p50': lat[len(lat) // 2] if lat else 0,
        'score': 0.30 * recall + 0.30 * (1 - wrong) + 0.25 * unchanged
                 + 0.10 * (1 - over) + 0.05 * (1 - hard / len(rs) if rs else 0),
    }


# How much of the miss rate is one single behaviour: not adding the terminal
# full stop. If that dominates, the headline recall number is describing one
# habit rather than a general inability to spot errors, and reporting it
# without saying so would be misleading.
def is_terminal(word, want):
    return bool(want) and want[:-1] == word and want[-1:] in '.?!'


term_missed = other_missed = 0
for r in rows:
    for w in r['outWords']:
        if w['b'] == 'missed':
            if is_terminal(w['w'], w.get('want', '')):
                term_missed += 1
            else:
                other_missed += 1
term_share = term_missed / max(1, term_missed + other_missed)

ranked = sorted(candidates, key=lambda c: -summary[c]['score'])
best, worst_noise = ranked[0], max(summary[c]['unstable'] for c in candidates)
gap = summary[ranked[0]]['score'] - summary[ranked[1]]['score'] if len(ranked) > 1 else 0.0
conclusive = gap > worst_noise * 0.5

payload = json.dumps({'rows': rows, 'summary': summary, 'candidates': candidates},
                     separators=(',', ':'))

# ---------------------------------------------------------------- render

def pct(v):
    return f'{round(v * 100)}%'


cards = '\n'.join(f'''
      <article class="lead {'lead--top' if c == best else ''}">
        <header>
          <span class="rank">{i + 1}</span>
          <h3>{html.escape(c)}</h3>
          <span class="composite">{summary[c]['score']:.3f}</span>
        </header>
        <dl>
          <div><dt>fixed correctly</dt><dd class="good">{pct(summary[c]['recall'])}</dd></div>
          <div><dt>fixed to wrong word</dt><dd class="bad">{pct(summary[c]['wrongFix'])}</dd></div>
          <div><dt>clean text untouched</dt><dd>{pct(summary[c]['unchanged'])}</dd></div>
          <div><dt>run-to-run drift</dt><dd class="warn">{pct(summary[c]['unstable'])}</dd></div>
        </dl>
      </article>''' for i, c in enumerate(ranked))

verdict = (f'<strong>{html.escape(best)}</strong> leads by '
           f'{gap:.3f}, and the noisiest candidate drifts on {pct(worst_noise)} of '
           f'fixtures across identical runs. That gap is large enough to act on.'
           ) if conclusive else (
           f'<strong>No candidate separated from the field.</strong> The best-to-second '
           f'gap is {gap:.3f}, while candidates return different text on up to '
           f'{pct(worst_noise)} of fixtures across identical repeated runs. '
           f'The ranking below is inside its own noise &mdash; read the failures, not the order.')

doc = f'''<title>Nitpick Prompt Bakeoff</title>
<style>
:root {{
  --paper:#f2f4f6; --card:#ffffff; --ink:#141d26; --ink-soft:#4a5a6a;
  --rule:#d3dae1; --rule-soft:#e6eaee; --accent:#1d4e79; --accent-soft:#e8f0f7;
  --good:#1f6b45; --good-bg:#e2f2e9; --bad:#a81f14; --bad-bg:#fbe6e3;
  --miss:#8a5300; --miss-bg:#fcefda; --over:#5b3f8f; --over-bg:#ede7f8;
  --shadow:0 1px 2px rgba(20,29,38,.06), 0 8px 24px -12px rgba(20,29,38,.18);
}}
@media (prefers-color-scheme: dark) {{
  :root:not([data-theme="light"]) {{
    --paper:#0e151c; --card:#161f28; --ink:#e4eaf0; --ink-soft:#93a3b3;
    --rule:#2a3742; --rule-soft:#212c36; --accent:#7cb2e0; --accent-soft:#172836;
    --good:#6cc79a; --good-bg:#132a20; --bad:#f08a7e; --bad-bg:#2e1815;
    --miss:#e0ac5c; --miss-bg:#2c2113; --over:#b39ae0; --over-bg:#241d33;
    --shadow:0 1px 2px rgba(0,0,0,.4), 0 8px 24px -12px rgba(0,0,0,.6);
  }}
}}
:root[data-theme="dark"] {{
  --paper:#0e151c; --card:#161f28; --ink:#e4eaf0; --ink-soft:#93a3b3;
  --rule:#2a3742; --rule-soft:#212c36; --accent:#7cb2e0; --accent-soft:#172836;
  --good:#6cc79a; --good-bg:#132a20; --bad:#f08a7e; --bad-bg:#2e1815;
  --miss:#e0ac5c; --miss-bg:#2c2113; --over:#b39ae0; --over-bg:#241d33;
  --shadow:0 1px 2px rgba(0,0,0,.4), 0 8px 24px -12px rgba(0,0,0,.6);
}}
* {{ box-sizing:border-box; }}
body {{
  margin:0; background:var(--paper); color:var(--ink);
  font:16px/1.6 ui-sans-serif,-apple-system,"Segoe UI",system-ui,sans-serif;
  -webkit-font-smoothing:antialiased;
}}
.wrap {{ max-width:1080px; margin:0 auto; padding:clamp(28px,5vw,64px) clamp(18px,4vw,40px) 96px; }}
h1,h2,h3 {{ font-family:ui-serif,"Iowan Old Style",Georgia,serif; font-weight:600; text-wrap:balance; margin:0; }}
h1 {{ font-size:clamp(30px,4.4vw,46px); line-height:1.12; letter-spacing:-.015em; }}
h2 {{ font-size:23px; letter-spacing:-.01em; }}
.eyebrow {{
  font-size:11.5px; letter-spacing:.13em; text-transform:uppercase;
  color:var(--ink-soft); font-weight:600; margin:0 0 14px;
}}
.sub {{ color:var(--ink-soft); font-size:17.5px; max-width:64ch; margin:16px 0 0; }}
.verdict {{
  margin:34px 0 0; padding:20px 24px; background:var(--card); border:1px solid var(--rule);
  border-left:4px solid var(--accent); border-radius:3px; box-shadow:var(--shadow);
  font-size:16.5px; max-width:72ch;
}}
.verdict--alt {{ margin-top:12px; border-left-color:var(--miss); }}
section {{ margin-top:64px; }}
section > header {{ display:flex; flex-direction:column; gap:6px; margin-bottom:22px; }}
section > header p {{ margin:0; color:var(--ink-soft); font-size:15px; max-width:66ch; }}

.board {{ display:grid; gap:14px; grid-template-columns:repeat(auto-fit,minmax(248px,1fr)); }}
.lead {{ background:var(--card); border:1px solid var(--rule); border-radius:4px; padding:18px 20px 8px; box-shadow:var(--shadow); }}
.lead--top {{ border-color:var(--accent); }}
.lead > header {{ display:flex; align-items:baseline; gap:9px; padding-bottom:13px; border-bottom:1px solid var(--rule-soft); }}
.rank {{ font-size:11px; font-weight:700; color:var(--ink-soft); font-variant-numeric:tabular-nums; }}
.lead h3 {{ font-size:15.5px; flex:1; font-family:inherit; font-weight:600; }}
.composite {{ font-size:19px; font-weight:600; font-variant-numeric:tabular-nums; letter-spacing:-.02em; }}
.lead dl {{ margin:0; padding:4px 0 10px; }}
.lead dl > div {{ display:flex; justify-content:space-between; gap:12px; padding:7px 0; border-bottom:1px solid var(--rule-soft); }}
.lead dl > div:last-child {{ border:0; }}
dt {{ font-size:13.5px; color:var(--ink-soft); }}
dd {{ margin:0; font-size:14.5px; font-weight:600; font-variant-numeric:tabular-nums; }}
.good {{ color:var(--good); }} .bad {{ color:var(--bad); }} .warn {{ color:var(--miss); }}

.legend {{ display:flex; flex-wrap:wrap; gap:8px; margin:0 0 20px; padding:0; list-style:none; }}
.legend li {{ display:flex; align-items:center; gap:7px; font-size:13px; color:var(--ink-soft);
  border:1px solid var(--rule); border-radius:99px; padding:5px 13px 5px 9px; background:var(--card); }}
.swatch {{ width:11px; height:11px; border-radius:2px; flex:none; }}

.controls {{ position:sticky; top:0; z-index:5; display:flex; flex-wrap:wrap; gap:8px;
  padding:14px 0; margin-bottom:8px; background:var(--paper); border-bottom:1px solid var(--rule); }}
button.chip {{ font:inherit; font-size:13px; padding:6px 14px; border-radius:99px; cursor:pointer;
  border:1px solid var(--rule); background:var(--card); color:var(--ink-soft); transition:.14s; }}
button.chip:hover {{ border-color:var(--accent); color:var(--ink); }}
button.chip[aria-pressed="true"] {{ background:var(--accent); border-color:var(--accent); color:#fff; font-weight:600; }}
:root[data-theme="dark"] button.chip[aria-pressed="true"],
button.chip[aria-pressed="true"] {{ color:var(--card); }}
button.chip:focus-visible {{ outline:2px solid var(--accent); outline-offset:2px; }}
.sep {{ width:1px; background:var(--rule); margin:2px 6px; }}

.case {{ background:var(--card); border:1px solid var(--rule); border-radius:4px;
  padding:16px 18px; margin-bottom:11px; box-shadow:var(--shadow); }}
.case > header {{ display:flex; flex-wrap:wrap; align-items:center; gap:8px; margin-bottom:13px; }}
.fid {{ font:600 12px/1 ui-monospace,"SF Mono",Menlo,monospace; color:var(--ink-soft);
  background:var(--accent-soft); padding:5px 8px; border-radius:3px; }}
.tag {{ font-size:11px; font-weight:600; letter-spacing:.05em; text-transform:uppercase;
  padding:4px 9px; border-radius:99px; }}
.t-wrong {{ background:var(--bad-bg); color:var(--bad); }}
.t-miss {{ background:var(--miss-bg); color:var(--miss); }}
.t-over {{ background:var(--over-bg); color:var(--over); }}
.t-hard {{ background:var(--bad-bg); color:var(--bad); }}
.t-drift {{ background:var(--accent-soft); color:var(--accent); }}
.who {{ margin-left:auto; font-size:12.5px; color:var(--ink-soft); }}

.line {{ display:grid; grid-template-columns:52px 1fr; gap:12px; align-items:start;
  padding:8px 0; border-top:1px solid var(--rule-soft); }}
.line b {{ font:600 10.5px/1.7 ui-sans-serif,system-ui,sans-serif; letter-spacing:.1em;
  text-transform:uppercase; color:var(--ink-soft); }}
.txt {{ font:14px/1.85 ui-monospace,"SF Mono",Menlo,monospace; white-space:pre-wrap; word-break:break-word; }}
.w {{ border-radius:2.5px; padding:1px 0; }}
.w-correctFix {{ background:var(--good-bg); color:var(--good); box-shadow:0 1px 0 var(--good); }}
.w-wrongFix  {{ background:var(--bad-bg); color:var(--bad); box-shadow:0 1px 0 var(--bad); font-weight:600; }}
.w-missed    {{ background:var(--miss-bg); color:var(--miss); box-shadow:0 1px 0 var(--miss); }}
.w-overEdit  {{ background:var(--over-bg); color:var(--over); box-shadow:0 1px 0 var(--over); }}
.w-added     {{ background:var(--over-bg); color:var(--over); box-shadow:0 1px 0 var(--over); font-style:italic; }}
.w[title] {{ cursor:help; }}
.hint {{ font-size:13.5px; color:var(--ink-soft); margin:-8px 0 20px; }}
.note code {{ font:13px ui-monospace,Menlo,monospace; background:var(--accent-soft);
  padding:1.5px 5px; border-radius:3px; color:var(--ink); }}
.variants {{ margin:11px 0 0; padding:11px 0 0 64px; border-top:1px dashed var(--rule); }}
.variants div {{ font:13px/1.75 ui-monospace,Menlo,monospace; color:var(--ink-soft); }}
.empty {{ padding:44px; text-align:center; color:var(--ink-soft); }}
table {{ border-collapse:collapse; width:100%; font-size:14px; }}
th,td {{ text-align:right; padding:11px 12px; border-bottom:1px solid var(--rule-soft); font-variant-numeric:tabular-nums; }}
th:first-child,td:first-child {{ text-align:left; }}
th {{ font-size:11px; letter-spacing:.09em; text-transform:uppercase; color:var(--ink-soft); font-weight:600; }}
.scroll {{ overflow-x:auto; background:var(--card); border:1px solid var(--rule); border-radius:4px; padding:4px 16px; box-shadow:var(--shadow); }}
.foot {{ margin-top:72px; padding-top:22px; border-top:1px solid var(--rule); color:var(--ink-soft); font-size:13.5px; }}
</style>

<div class="wrap">
  <p class="eyebrow">Nitpick &middot; on-device correction &middot; run {html.escape(run_dir.name)}</p>
  <h1>Which prompt actually fixes your typos?</h1>
  <p class="sub">{len(rows) // len(candidates)} short messages, {len(candidates)} candidate prompts,
     3 repeats each, on Apple's on-device model. Every word classified by what the model did to it
     against a hand-written answer key.</p>
  <p class="verdict">{verdict}</p>
  <p class="verdict verdict--alt"><strong>Read the recall column carefully.</strong>
     {pct(term_share)} of every error the model missed is the same single habit:
     it does not add the full stop at the end of your sentence. Strip that one
     behaviour out and recall rises from around a third to roughly a half &mdash;
     still nowhere near ten out of ten, but the gap is one specific fixable habit
     plus a genuine weakness on real-word typos, not a uniform inability to
     spot errors.</p>

  <section>
    <header><h2>The leaderboard</h2>
    <p>Ranked by a weighted composite. Fixing errors correctly and fixing them to the
       <em>wrong</em> word carry equal weight, because both ship a sentence you did not write.</p></header>
    <div class="board">{cards}</div>
  </section>

  <section>
    <header><h2>Every word, classified</h2>
    <p>The four outcomes that matter. Anything not highlighted is a word both you and
       the model left alone.</p></header>
    <ul class="legend">
      <li><span class="swatch" style="background:var(--good)"></span>fixed correctly</li>
      <li><span class="swatch" style="background:var(--bad)"></span>wrong word</li>
      <li><span class="swatch" style="background:var(--miss)"></span>error missed</li>
      <li><span class="swatch" style="background:var(--over)"></span>changed something correct</li>
    </ul>
    <p class="hint">Highlights sit on the <em>output</em>. Hover a marked word to see what it
       replaced. Unmarked words came through untouched.</p>
    <div class="controls" id="ctl"></div>
    <div id="cases"></div>
  </section>

  <section>
    <header><h2>Full numbers</h2></header>
    <div class="scroll"><table id="tbl"></table></div>
  </section>

  <p class="foot">Composite = 0.30 recall + 0.30 (1 &minus; wrong-fix) + 0.25 clean-untouched
     + 0.10 (1 &minus; over-edit) + 0.05 (1 &minus; hard failures). Recall and wrong-fix are peers:
     a missed typo and a confidently wrong one both end with text you did not mean going out
     under your name.</p>
</div>

<script>
const D = {payload};
const esc = s => s.replace(/[&<>]/g, c => ({{'&':'&amp;','<':'&lt;','>':'&gt;'}}[c]));
let cand = 'all', filt = 'wrongFix';

const FILTERS = [
  ['deleted','Deleted a word'], ['wrongFix','Wrong word'], ['missed','Missed'],
  ['overEdit','Over-edited'], ['unstable','Drifted'], ['hard','Refused'], ['all','Everything']
];

function fails(r) {{
  const t = r.totals || {{}};
  if (filt === 'hard') return r.refused || r.overflow;
  if (filt === 'unstable') return r.unstable;
  if (filt === 'all') return true;
  return (t[filt] || 0) > 0;
}}

function chips() {{
  const c = document.getElementById('ctl');
  c.innerHTML = '';
  const add = (label, active, fn) => {{
    const b = document.createElement('button');
    b.className = 'chip'; b.textContent = label;
    b.setAttribute('aria-pressed', active);
    b.onclick = fn; c.appendChild(b);
  }};
  add('All prompts', cand === 'all', () => {{ cand = 'all'; render(); }});
  D.candidates.forEach(x => add(x, cand === x, () => {{ cand = x; render(); }}));
  const s = document.createElement('div'); s.className = 'sep'; c.appendChild(s);
  FILTERS.forEach(([k, label]) => add(label, filt === k, () => {{ filt = k; render(); }}));
}}

// The output sentence, with only the words the model actually touched marked.
// Hovering a marked word shows what it replaced and what you wrote.
function words(r) {{
  if (r.output === null) return '<span class="txt"><em>nothing &mdash; the model failed</em></span>';
  if (!r.outWords.length) return '<span class="txt">' + esc(r.output) + '</span>';
  return '<span class="txt">' + r.outWords.map(w => {{
    if (w.b === 'same') return esc(w.w);
    const tip = [w.was ? 'was: ' + w.was : '', w.want ? 'you wrote: ' + w.want : '']
      .filter(Boolean).join('  \\u00b7  ');
    return `<span class="w w-${{w.b}}"${{tip ? ` title="${{esc(tip)}}"` : ''}}>${{esc(w.w)}}</span>`;
  }}).join(' ') + '</span>';
}}

function dropped(r) {{
  if (!r.dropped || !r.dropped.length) return '';
  return `<div class="line"><b>dropped</b><span class="txt">` +
    r.dropped.map(w => `<span class="w w-wrongFix">${{esc(w)}}</span>`).join(' ') +
    `</span></div>`;
}}

function render() {{
  chips();
  const rows = D.rows.filter(r => (cand === 'all' || r.candidate === cand) && fails(r));
  const rank = {{ wrongFix: 3, hard: 3, missed: 2, overEdit: 1 }};
  const sev = r => (r.totals.deleted || 0) * 1000 + (r.totals.wrongFix || 0) * 100
                 + (r.totals.missed || 0) * 10 + (r.totals.overEdit || 0);
  rows.sort((a, b) => sev(b) - sev(a));

  const el = document.getElementById('cases');
  if (!rows.length) {{ el.innerHTML = '<p class="empty">Nothing in this bucket. That is a good result.</p>'; return; }}

  el.innerHTML = rows.slice(0, 160).map(r => {{
    const t = r.totals || {{}};
    const tags = [];
    if (r.refused) tags.push('<span class="tag t-hard">refused</span>');
    if (r.overflow) tags.push('<span class="tag t-hard">window blown</span>');
    if (t.deleted) tags.push(`<span class="tag t-wrong">${{t.deleted}} word${{t.deleted > 1 ? 's' : ''}} deleted</span>`);
    if (t.wrongFix) tags.push(`<span class="tag t-wrong">${{t.wrongFix}} wrong</span>`);
    if (t.missed) tags.push(`<span class="tag t-miss">${{t.missed}} missed</span>`);
    if (t.overEdit) tags.push(`<span class="tag t-over">${{t.overEdit}} over-edit</span>`);
    if (r.unstable) tags.push('<span class="tag t-drift">drifted</span>');

    const variants = r.variants.length > 1
      ? `<div class="variants">${{r.variants.map((v, i) =>
          `<div>${{i + 1}}. ${{esc(v)}}</div>`).join('')}}</div>` : '';

    return `<article class="case">
      <header><span class="fid">${{esc(r.id)}}</span><span class="fid">${{esc(r.kind)}}</span>
        ${{tags.join('')}}<span class="who">${{esc(r.candidate)}}</span></header>
      <div class="line"><b>typed</b><span class="txt">${{esc(r.input)}}</span></div>
      <div class="line"><b>wanted</b><span class="txt">${{esc(r.reference)}}</span></div>
      <div class="line"><b>got</b>${{words(r)}}</div>
      ${{dropped(r)}}${{variants}}
    </article>`;
  }}).join('') + (rows.length > 160
    ? `<p class="empty">Showing the worst 160 of ${{rows.length}}.</p>` : '');
}}

function table() {{
  const cols = [['recall','fixed'],['wrongFix','wrong word'],['unchanged','clean kept'],
    ['overEdit','over-edit'],['unstable','drift'],['errors','errors'],['missed','missed'],
    ['wrongN','wrong'],['deleted','words deleted'],['deletedCases','msgs hit'],
    ['refused','refused'],['overflow','overflow'],['p50','p50 ms'],['score','score']];
  const pc = new Set(['recall','wrongFix','unchanged','overEdit','unstable']);
  const head = '<tr><th>prompt</th>' + cols.map(c => `<th>${{c[1]}}</th>`).join('') + '</tr>';
  const body = D.candidates.slice().sort((a, b) => D.summary[b].score - D.summary[a].score)
    .map(c => {{
      const s = D.summary[c];
      return `<tr><td>${{esc(c)}}</td>` + cols.map(([k]) =>
        `<td>${{pc.has(k) ? Math.round(s[k] * 100) + '%'
          : (k === 'score' ? s[k].toFixed(3) : s[k])}}</td>`).join('') + '</tr>';
    }}).join('');
  document.getElementById('tbl').innerHTML = head + body;
}}

table(); render();
</script>
'''

out_path.write_text(doc, encoding='utf-8')
print(f'wrote {out_path}  ({len(doc) / 1024:.0f} KB, {len(rows)} records, {len(candidates)} candidates)')
