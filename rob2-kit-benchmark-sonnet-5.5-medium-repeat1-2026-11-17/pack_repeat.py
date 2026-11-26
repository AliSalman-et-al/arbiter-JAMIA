"""Pack one repeat run (bench/repeats.sh, 2026-11-17) in the same layout as the October deliveries
(rob2-kit-benchmark-sonnet-5.5-medium-2026-10-12.zip, nokit-baseline-sonnet-5.5-medium-2026-10-14.zip).

Expects bench/score.py to have written <bench>/results-105 and <bench>/results-102 already (and, for no-kit,
bench/continues.py to have written <bench>/continues.csv). Adds the xlsx copies of the result csvs, the logs,
the bundles (kit), the scripts and a README, then zips to eval/<name>.zip.

Usage: uv run --with openpyxl python bench/pack_repeat.py --bench ~/rob2-bench-sonnet-rep1 --rep 1 [--nokit]"""
import argparse, csv, glob, json, os, shutil, statistics, zipfile
import openpyxl
from openpyxl.styles import Font

HERE = os.path.dirname(os.path.abspath(__file__)); META = os.path.dirname(HERE); EVAL = os.path.dirname(META)
ap = argparse.ArgumentParser(); ap.add_argument("--bench", required=True); ap.add_argument("--rep", type=int, required=True)
ap.add_argument("--nokit", action="store_true"); ap.add_argument("--date", default="2026-11-17")
a = ap.parse_args(); bench = os.path.expanduser(a.bench)
name = (f"nokit-baseline-sonnet-5.5-medium-repeat{a.rep}-{a.date}" if a.nokit
        else f"rob2-kit-benchmark-sonnet-5.5-medium-repeat{a.rep}-{a.date}")
dst = f"{bench}/pack/{name}"
shutil.rmtree(dst, ignore_errors=True); os.makedirs(dst)


def to_xlsx(src, out, title):
    rows = list(csv.reader(open(src, encoding="utf-8")))
    wb = openpyxl.Workbook(); ws = wb.active; ws.title = title[:31]
    for r in rows:
        ws.append([int(v) if v.isdigit() else v for v in r])
    for c in ws[1]:
        c.font = Font(bold=True)
    ws.freeze_panes = "B2"; ws.auto_filter.ref = ws.dimensions
    for i, col in enumerate(zip(*rows)):
        ws.column_dimensions[openpyxl.utils.get_column_letter(i + 1)].width = min(60, max(10, max(len(v) for v in col[:200]) + 2))
    wb.save(out)


for scope in ("results-105", "results-102"):
    os.makedirs(f"{dst}/{scope}")
    for f in sorted(glob.glob(f"{bench}/{scope}/*")):
        shutil.copy(f, f"{dst}/{scope}/")
        if f.endswith(".csv"):
            stem = os.path.basename(f)[:-4]
            to_xlsx(f, f"{dst}/{scope}/{stem}.xlsx", stem if a.nokit else stem.replace("rob2kit-", ""))

metas = {os.path.basename(os.path.dirname(p)): json.load(open(p)) for p in glob.glob(f"{bench}/logs/*/meta.json")}
assert len(metas) == 105, len(metas)
shutil.copytree(f"{bench}/logs", f"{dst}/logs")
tokens = 0
for p in glob.glob(f"{bench}/logs/*/turn*.jsonl"):
    for line in open(p):
        if '"type":"result"' in line.replace(" ", ""):
            u = json.loads(line).get("usage", {})
            tokens += sum(u.get(k, 0) for k in ("input_tokens", "output_tokens", "cache_read_input_tokens", "cache_creation_input_tokens"))
minutes = statistics.median(sum(t.get("seconds", 0) for t in m.get("turns", [])) / 60 for m in metas.values())
for s in ("run_all.py", "score.py", "repeats.sh", "pack_repeat.py"):
    shutil.copy(f"{HERE}/{s}", dst)


def headline(scope):
    lines = open(f"{bench}/{scope}/accuracy.md", encoding="utf-8").read().splitlines()
    i = lines.index("| scope | cells | exact | Low vs SC/High | all-Low baseline |")
    return "\n".join(lines[i:i + 5])


if a.nokit:
    shutil.copy(f"{HERE}/run_nokit_case.py", dst); shutil.copy(f"{HERE}/build_nokit_inputs.py", dst)
    shutil.copy(f"{HERE}/nokit-format.txt", dst); shutil.copy(f"{bench}/continues.csv", dst)
    oct_pack = os.path.expanduser("~/rob2-bench-nokit-sonnet/pack/nokit-baseline-sonnet-5.5-medium-2026-10-14")
    shutil.copytree(f"{oct_pack}/registry-markdown", f"{dst}/registry-markdown")
    n_cont = sum(1 for _ in csv.DictReader(open(f"{bench}/continues.csv", encoding="utf-8")))
    readme = f"""# No-kit baseline: Claude Code, Sonnet 5.5 (Medium), repeat {a.rep}

Repeat {a.rep} of 2 for run-to-run variability, run {a.date} overnight with `repeats.sh`. Same setup as the
2026-10-14 no-kit baseline (`nokit-baseline-sonnet-5.5-medium-2026-10-14`): Claude Code 2.1.278 (pinned binary),
model claude-sonnet-5-5, effort medium, no rob2-kit, the same isolated scratch home, the same prompt and output-format
sentence (nokit-format.txt) and the same stop rule. Inputs are byte-identical to the October run in all 105 case
folders (each trial's folder as delivered, plus registry/<NCT>.md and the protocol and SAP PDFs from the October kit
run; nothing re-fetched; copies of the registry Markdown in registry-markdown/). Every session loaded only Read,
Glob and Grep, no MCP servers and no skills. All 105 complete in one turn; {n_cont} "Continue." replies
(continues.csv).

Scored on Ali's 102 (atwine-2020, haney-2004, herrmann-2016 excluded) in results-102/ and on all 105 in
results-105/.

## Results on the 102

{headline("results-102")}

Files: results-102/ and results-105/ (model-domain-labels and model-signalling-answers as .xlsx and .csv,
accuracy.md), logs/<slug>/ (turn1.jsonl, final.md = the model's answer, meta.json), registry-markdown/, scripts.

Median {minutes:.1f} minutes per case. Usage over the run: about {tokens / 1e6:.0f}M tokens.
"""
else:
    shutil.copy(f"{HERE}/run_case.py", dst); shutil.copy(f"{HERE}/claude-home-settings.json", dst)
    os.makedirs(f"{dst}/bundles")
    for s in metas:
        z = glob.glob(f"{bench}/cases/{s}/.rob2-kit/finalized/*.rob2.zip"); assert len(z) == 1, s
        shutil.copy(z[0], f"{dst}/bundles/{s}.rob2.zip")
    readme = f"""# rob2-kit (ARBITER) benchmark: Claude Code, Sonnet 5.5 (Medium), repeat {a.rep}

Repeat {a.rep} of 2 for run-to-run variability, run {a.date} overnight with `repeats.sh`, on the 105 trials of
`rob2-meta-set-full-2026-10-03`. Same setup as the 2026-10-12 run (`rob2-kit-benchmark-sonnet-5.5-medium-2026-10-12`).
All 105 cases finalized, every case in exactly two turns.

## Results on the 102

Ali's 102 (atwine-2020, haney-2004, herrmann-2016 excluded). All 105 are in results-105/.

{headline("results-102")}

Only cells with a human label of Low, Some concerns or High are scored. Overall is absent for 21 trials whose meta
gives no per-trial overall.

- `results-102/rob2kit-domain-labels.xlsx` (and `.csv`): one row per trial, rob2-kit D1-D5 and Overall beside the
  human labels, with exact and Low vs SC/High match flags.
- `results-102/rob2kit-signalling-answers.xlsx` (and `.csv`): one row per trial and signalling question, with
  rob2-kit's answer, whether the question was active, and its justification.

## Setup

- Same as October: rob2-kit commit 2848c79 loaded with `--plugin-dir` from the same local clone, Claude Code 2.1.278
  (pinned binary), `claude -p --model claude-sonnet-5-5 --effort medium --output-format stream-json --verbose
  --permission-mode bypassPermissions`, the same isolated `CLAUDE_CONFIG_DIR` and environment, the same prompt
  (`/rob2-assess Assess risk of bias for {{assess_outcome}} defined as {{assess_values_as_printed}} in {{slug}}.`) and
  the same approval emulation (`rob2 review` answered `yes`, then "Approved." and nothing else). Every session loaded
  only the rob2-kit plugin and its MCP server (plus Claude Code's built-in agents-md).
- Input case folders are byte-identical to October's in all 105 cases.
- Differences from October, none of them changes to the harness: (1) rob2-kit fetches the ClinicalTrials.gov record
  live, so the repeats got the current records. In October the fetch timed out for hundscheid-2022, leader and
  monaleesa-2, which were assessed without a registry record; both repeats had it. The other records differ only by
  ClinicalTrials.gov's own updates since October (site geocodes, added references, one sponsor name). (2) The rob2-kit
  MCP server was usually already connected when the session started (in October it was still starting), so some
  second turns reused the tools loaded in the first turn instead of searching for them again. The tool set was the
  same.
- Logs: `logs/<slug>/turn1.jsonl` and `turn2.jsonl` (stream-json), `review.txt` (the approval), `meta.json` (prompt,
  commit, timings, usage). Finalized bundles: `bundles/<slug>.rob2.zip`.
- Scripts: `run_case.py`, `run_all.py`, `score.py`, `repeats.sh`, `pack_repeat.py`.

Median {minutes:.1f} minutes per case. Usage over the run: about {tokens / 1e6:.0f}M tokens, almost all cache reads.
"""
open(f"{dst}/README.md", "w", encoding="utf-8").write(readme)
zp = f"{EVAL}/{name}.zip"
with zipfile.ZipFile(zp, "w", zipfile.ZIP_DEFLATED) as z:
    for root, _, files in os.walk(dst):
        for f in sorted(files):
            p = os.path.join(root, f); z.write(p, os.path.relpath(p, os.path.dirname(dst)))
print(zp, round(os.path.getsize(zp) / 2**20, 1), "MiB")
