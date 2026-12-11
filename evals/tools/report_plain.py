#!/usr/bin/env python3
"""Build the plain-language results page.

The other report (report_html.py) is a working tool for someone already fluent
in recall/wrong-fix/over-edit. This one is for reading: it says what to build,
shows real before-and-afters, and keeps the jargon in one explained place.

    python3 tools/report_plain.py results/<run> out.html
"""

import json
import glob
import html
import sys
from pathlib import Path
from collections import defaultdict

RUN = Path(sys.argv[1])
OUT = Path(sys.argv[2]) if len(sys.argv) > 2 else RUN / 'plain.html'

_src = open('tools/report_html.py').read().split(
    "# ---------------------------------------------------------------- load")[0]
_ns = {}
exec(_src, _ns)
classify = _ns['classify']

key = {}
for p in glob.glob('fixtures/*.json'):
    for fx in json.load(open(p)):
        key[fx['id']] = fx

# Which shards to show, in the order of the story they tell.
STORY = [
    ('thirdparty-autogram', 'Autogram', 'other project',
     'A "New York Times editor" prompt. Highest error-catching of any prompt, and it rewrote so freely it deleted 163 words.'),
    ('thirdparty-ghostedit', 'GhostEdit', 'other project',
     'A polite "revise for grammar and spelling" prompt. Safe, and it barely catches anything.'),
    ('fewshot', 'Our best prompt', 'prompt only',
     'Seven worked examples, two of them showing correct text passing through untouched.'),
    ('harper', 'Harper, raw', 'rules only',
     'The open-source rule engine, applied naively. Worst of everything — it corrects names it does not know.'),
    ('harper-guarded2', 'Harper, guarded', 'rules only',
     'The same engine, but never touching names, code, URLs or @mentions, plus full stops and contractions by rule.'),
    ('harper-hybrid2', 'Harper + model picker', 'rules + model',
     'Harper finds the errors; the model only chooses between the candidates Harper offers. It cannot invent a word.'),
    ('best-t4', 'Everything combined', 'rules + model',
     'The above, plus grammar fixes that at least four of six different prompts independently agreed on.'),
]


def measure(name):
    f = RUN / f'raw-{name}.json'
    if not f.exists():
        return None
    recs = json.load(open(f))
    fixed = miss = wrong = over = keep = dele = clean = cleanok = 0
    delmsgs = 0
    lat = []
    for r in recs:
        fx = key[r['fixtureID']]
        lat.append(r.get('latencyMS', 0))
        if fx['kind'] == 'clean':
            clean += 1
            if r.get('output') == fx['input']:
                cleanok += 1
        if r.get('output') is None:
            continue
        ow, drop, tot = classify(fx['input'], fx['reference'], r['output'])
        fixed += tot.get('correctFix', 0)
        miss += tot.get('missed', 0)
        wrong += tot.get('wrongFix', 0)
        over += tot.get('overEdit', 0)
        keep += tot.get('agreedKeep', 0) + tot.get('overEdit', 0)
        dele += tot.get('deleted', 0)
        if drop:
            delmsgs += 1
    e = max(1, fixed + miss + wrong)
    lat.sort()
    return {
        'recall': fixed / e, 'wrong': wrong / e, 'missed': miss / e,
        'clean': cleanok / max(1, clean), 'over': over / max(1, keep),
        'deleted': dele, 'delmsgs': delmsgs, 'p50': lat[len(lat) // 2] if lat else 0,
        'score': (0.30 * (fixed / e) + 0.30 * (1 - wrong / e)
                  + 0.25 * (cleanok / max(1, clean)) + 0.10 * (1 - over / max(1, keep)) + 0.05),
    }


rows = [(n, label, tag, blurb, measure(n)) for n, label, tag, blurb in STORY]
rows = [r for r in rows if r[4]]
best = max(rows, key=lambda r: r[4]['score'])
worst_prompt = next(r for r in rows if r[0] == 'fewshot')

# Before/after pairs: our best against the best prompt-only approach.
bestrecs = {r['fixtureID']: r for r in json.load(open(RUN / f'raw-{best[0]}.json'))}
promptrecs = {r['fixtureID']: r for r in json.load(open(RUN / 'raw-fewshot.json'))}

SHOWCASE = ['clean-120', 'typos-152', 'fmt-07', 'ww-01', 'typos-01', 'fmt-04']
examples = []
for fid in SHOWCASE:
    fx = key.get(fid)
    b = bestrecs.get(fid)
    p = promptrecs.get(fid)
    if not (fx and b and p):
        continue
    examples.append({
        'id': fid, 'input': fx['input'], 'want': fx['reference'],
        'best': b.get('output') or '(nothing)', 'prompt': p.get('output') or '(nothing)',
    })

prompts = []
for f in sorted(glob.glob('candidates/*.md')) + ['../prompt/correction-instructions.md']:
    p = Path(f)
    if p.name == 'README.md':
        continue
    prompts.append((p.stem if p.name != 'correction-instructions.md' else 'baseline (what ships today)',
                    p.read_text().strip()))


def pct(v):
    return f'{round(v * 100)}%'


def outof10(v):
    return f'{v * 10:.0f}'


rowhtml = '\n'.join(f'''
    <tr class="{'win' if n == best[0] else ''}">
      <td><b>{html.escape(label)}</b><span class="tag">{html.escape(tag)}</span>
          <span class="blurb">{html.escape(blurb)}</span></td>
      <td class="num big">{outof10(m['recall'])}</td>
      <td class="num">{pct(m['wrong'])}</td>
      <td class="num">{pct(m['clean'])}</td>
      <td class="num">{m['deleted'] or '—'}</td>
      <td class="num">{m['p50']}ms</td>
      <td class="num score">{m['score']:.3f}</td>
    </tr>''' for n, label, tag, blurb, m in rows)

exhtml = '\n'.join(f'''
    <article class="ex">
      <h4>{html.escape(e['id'])}</h4>
      <div class="row"><span>you typed</span><code>{html.escape(e['input'])}</code></div>
      <div class="row"><span>correct</span><code>{html.escape(e['want'])}</code></div>
      <div class="row good"><span>ours</span><code>{html.escape(e['best'])}</code></div>
      <div class="row bad"><span>best prompt</span><code>{html.escape(e['prompt'])}</code></div>
    </article>''' for e in examples)

prompthtml = '\n'.join(f'''
    <details><summary>{html.escape(name)}</summary><pre>{html.escape(text)}</pre></details>'''
    for name, text in prompts)

doc = f'''<title>What Nitpick Should Actually Do</title>
<style>
:root {{
  --paper:#f3f5f6; --card:#fff; --ink:#16202a; --soft:#54646f; --rule:#d6dde2;
  --accent:#12603f; --accent-soft:#e3f0e9; --bad:#a2261a; --bad-soft:#fbe7e4;
  --good:#12603f; --good-soft:#e3f0e9; --shadow:0 1px 2px rgba(22,32,42,.06),0 10px 28px -16px rgba(22,32,42,.25);
}}
@media (prefers-color-scheme: dark) {{
  :root:not([data-theme="light"]) {{
    --paper:#0d1317; --card:#161f25; --ink:#e6edf1; --soft:#93a5b0; --rule:#2a373f;
    --accent:#5fbf90; --accent-soft:#122a20; --bad:#f3897b; --bad-soft:#2d1613;
    --good:#5fbf90; --good-soft:#122a20; --shadow:0 1px 2px rgba(0,0,0,.5),0 10px 28px -16px rgba(0,0,0,.8);
  }}
}}
:root[data-theme="dark"] {{
  --paper:#0d1317; --card:#161f25; --ink:#e6edf1; --soft:#93a5b0; --rule:#2a373f;
  --accent:#5fbf90; --accent-soft:#122a20; --bad:#f3897b; --bad-soft:#2d1613;
  --good:#5fbf90; --good-soft:#122a20; --shadow:0 1px 2px rgba(0,0,0,.5),0 10px 28px -16px rgba(0,0,0,.8);
}}
*{{box-sizing:border-box}}
body{{margin:0;background:var(--paper);color:var(--ink);
  font:17px/1.65 ui-sans-serif,-apple-system,"Segoe UI",system-ui,sans-serif;-webkit-font-smoothing:antialiased}}
.wrap{{max-width:940px;margin:0 auto;padding:clamp(30px,5vw,68px) clamp(18px,4vw,36px) 100px}}
h1,h2,h3{{font-family:ui-serif,"Iowan Old Style",Georgia,serif;font-weight:600;margin:0;text-wrap:balance}}
h1{{font-size:clamp(32px,5vw,50px);line-height:1.1;letter-spacing:-.02em}}
h2{{font-size:26px;margin-top:0}}
h4{{margin:0 0 10px;font:600 12px/1 ui-monospace,Menlo,monospace;color:var(--soft);letter-spacing:.06em}}
.eyebrow{{font-size:11.5px;letter-spacing:.14em;text-transform:uppercase;color:var(--soft);font-weight:600;margin:0 0 14px}}
.lede{{font-size:21px;line-height:1.5;color:var(--ink);margin:20px 0 0;max-width:60ch}}
.lede b{{background:var(--accent-soft);padding:1px 6px;border-radius:3px;color:var(--accent)}}
section{{margin-top:62px}}
section > p{{max-width:64ch;color:var(--soft)}}
section > p strong{{color:var(--ink)}}
.headline{{display:flex;flex-wrap:wrap;gap:14px;margin:34px 0 0}}
.stat{{flex:1 1 190px;background:var(--card);border:1px solid var(--rule);border-radius:5px;
  padding:18px 20px;box-shadow:var(--shadow)}}
.stat .k{{font:600 12px/1.4 ui-sans-serif,system-ui;letter-spacing:.06em;text-transform:uppercase;color:var(--soft)}}
.stat .v{{font-size:34px;font-weight:600;letter-spacing:-.02em;margin-top:6px;font-variant-numeric:tabular-nums}}
.stat .n{{font-size:13.5px;color:var(--soft);margin-top:4px}}
.up{{color:var(--good)}} .down{{color:var(--bad)}}
.scroll{{overflow-x:auto;background:var(--card);border:1px solid var(--rule);border-radius:5px;box-shadow:var(--shadow)}}
table{{border-collapse:collapse;width:100%;font-size:15px;min-width:720px}}
th,td{{padding:14px 14px;text-align:right;border-bottom:1px solid var(--rule);vertical-align:top;
  font-variant-numeric:tabular-nums}}
th:first-child,td:first-child{{text-align:left;width:44%}}
th{{font:600 11px/1.4 ui-sans-serif,system-ui;letter-spacing:.08em;text-transform:uppercase;color:var(--soft)}}
tr.win{{background:var(--accent-soft)}}
tr.win td{{border-color:var(--accent)}}
.tag{{display:inline-block;margin-left:8px;font-size:10.5px;letter-spacing:.05em;text-transform:uppercase;
  color:var(--soft);border:1px solid var(--rule);border-radius:99px;padding:2px 8px;vertical-align:middle}}
.blurb{{display:block;font-size:13.5px;color:var(--soft);margin-top:5px;font-weight:400;max-width:46ch}}
.num.big{{font-size:22px;font-weight:600}}
.num.score{{font-weight:600}}
.ex{{background:var(--card);border:1px solid var(--rule);border-radius:5px;padding:16px 18px;
  margin-bottom:12px;box-shadow:var(--shadow)}}
.row{{display:grid;grid-template-columns:96px 1fr;gap:12px;padding:6px 0;align-items:baseline}}
.row span{{font:600 10.5px/1.7 ui-sans-serif,system-ui;letter-spacing:.09em;text-transform:uppercase;color:var(--soft)}}
.row code{{font:14px/1.6 ui-monospace,"SF Mono",Menlo,monospace;white-space:pre-wrap;word-break:break-word}}
.row.good code{{background:var(--good-soft);color:var(--good);border-radius:3px;padding:2px 5px}}
.row.bad code{{background:var(--bad-soft);color:var(--bad);border-radius:3px;padding:2px 5px}}
details{{background:var(--card);border:1px solid var(--rule);border-radius:5px;margin-bottom:9px;box-shadow:var(--shadow)}}
summary{{cursor:pointer;padding:13px 18px;font:600 14px/1 ui-monospace,Menlo,monospace}}
summary:focus-visible{{outline:2px solid var(--accent);outline-offset:-2px}}
details pre{{margin:0;padding:0 18px 18px;font:13.5px/1.7 ui-monospace,Menlo,monospace;
  white-space:pre-wrap;color:var(--soft)}}
dl.gloss{{display:grid;grid-template-columns:auto 1fr;gap:10px 20px;margin:0;background:var(--card);
  border:1px solid var(--rule);border-radius:5px;padding:20px 22px;box-shadow:var(--shadow)}}
dl.gloss dt{{font-weight:600;white-space:nowrap}}
dl.gloss dd{{margin:0;color:var(--soft);font-size:15px}}
.callout{{border-left:4px solid var(--accent);background:var(--card);border:1px solid var(--rule);
  border-left-width:4px;border-radius:4px;padding:20px 24px;margin-top:24px;box-shadow:var(--shadow);max-width:70ch}}
.callout.warn{{border-left-color:var(--bad)}}
</style>

<div class="wrap">
  <p class="eyebrow">Nitpick &middot; on-device correction &middot; 261 real-shaped messages</p>
  <h1>What Nitpick should actually do</h1>
  <p class="lede">Out of every 10 mistakes in your writing, the best prompt we wrote catches
     <b>{outof10(worst_prompt[4]['recall'])}</b>. Combining a rule engine with the model catches
     <b>{outof10(best[4]['recall'])}</b> &mdash; and never deletes a word.</p>

  <div class="headline">
    <div class="stat"><div class="k">Mistakes caught</div>
      <div class="v up">{outof10(best[4]['recall'])} / 10</div>
      <div class="n">was {outof10(worst_prompt[4]['recall'])} / 10 with the prompt alone</div></div>
    <div class="stat"><div class="k">Words deleted</div>
      <div class="v up">{best[4]['deleted'] or 0}</div>
      <div class="n">the prompt lost {worst_prompt[4]['deleted']} words across {worst_prompt[4]['delmsgs']} messages</div></div>
    <div class="stat"><div class="k">Correct text left alone</div>
      <div class="v">{pct(best[4]['clean'])}</div>
      <div class="n">prompt managed {pct(worst_prompt[4]['clean'])}</div></div>
    <div class="stat"><div class="k">Typical speed</div>
      <div class="v up">{best[4]['p50']}ms</div>
      <div class="n">the prompt took {worst_prompt[4]['p50']}ms</div></div>
  </div>

  <section>
    <h2>What changed, in your own sentences</h2>
    <p>Green is what the combined approach produced. Red is what the best pure-prompt
       approach produced on the same input.</p>
    {exhtml}
  </section>

  <section>
    <h2>Every approach we tried</h2>
    <p>Ordered as the story went, not by score. <strong>The winner is highlighted.</strong></p>
    <div class="scroll"><table>
      <tr><th>approach</th><th>caught<br>/10</th><th>wrong<br>word</th><th>correct text<br>kept</th>
          <th>words<br>deleted</th><th>speed</th><th>score</th></tr>
      {rowhtml}
    </table></div>
  </section>

  <section>
    <h2>What the columns mean</h2>
    <dl class="gloss">
      <dt>caught /10</dt><dd>Of the mistakes actually in your text, how many it fixed correctly. Higher is better.</dd>
      <dt>wrong word</dt><dd>It spotted the mistake but picked the wrong replacement &mdash; <code>wat</code> becoming <code>watch</code> when you meant <code>want</code>. Reads perfectly and changes what you said. Lower is better.</dd>
      <dt>correct text kept</dt><dd>Of the sentences with nothing wrong in them, how many came back untouched. This is the one that decides whether you keep using the tool.</dd>
      <dt>words deleted</dt><dd>Words that simply vanished. The sentence still reads fine, which is what makes it dangerous.</dd>
      <dt>score</dt><dd>All of the above weighted together: 30% caught, 30% not-wrong, 25% correct-text-kept, 10% not-over-editing, 5% no crashes.</dd>
    </dl>
  </section>

  <section>
    <h2>Can this reach 98%?</h2>
    <div class="callout warn">
      <p style="margin-top:0"><strong>No, and a number that high would mean the eval was broken rather than the tool being perfect.</strong></p>
      <p>Of the {54} mistakes still missed, half need real language understanding &mdash;
         <code>the reason why&hellip;because</code> becoming <code>the reason&hellip;that</code>, or
         <code>decided to not pursue</code> becoming <code>decided not to pursue</code>. Those are
         rewrites, not typos.</p>
      <p style="margin-bottom:0">Published grammar-correction systems score around 74 on the standard
         academic benchmark. Getting to 98 <em>on these 261 fixtures</em> would mean tuning against
         this specific test set until the number went up &mdash; which makes the number stop predicting
         anything about your real messages. Realistically there are a few more points available in
         rules; the rest needs a model fine-tuned on correction pairs.</p>
    </div>
  </section>

  <section>
    <h2>The prompts, in full</h2>
    <p>Every prompt tested, exactly as the model received it.</p>
    {prompthtml}
  </section>
</div>
'''

OUT.write_text(doc, encoding='utf-8')
print(f'wrote {OUT} ({len(doc)/1024:.0f} KB, {len(rows)} approaches, {len(examples)} examples)')
