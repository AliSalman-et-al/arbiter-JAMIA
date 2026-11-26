# rob2-kit (ARBITER) benchmark: Claude Code, Sonnet 5.5 (Medium), repeat 2

Repeat 2 of 2 for run-to-run variability, run 2026-11-17 overnight with `repeats.sh`, on the 105 trials of
`rob2-meta-set-full-2026-10-03`. Same setup as the 2026-10-12 run (`rob2-kit-benchmark-sonnet-5.5-medium-2026-10-12`).
All 105 cases finalized, every case in exactly two turns.

## Results on the 102

Ali's 102 (atwine-2020, haney-2004, herrmann-2016 excluded). All 105 are in results-105/.

| scope | cells | exact | Low vs SC/High | all-Low baseline |
|---|---|---|---|---|
| D1-D5 pooled | 510 | 383/510 = 75.1% | 396/510 = 77.6% | 427/510 = 83.7% |
| Overall | 81 | 45/81 = 55.6% | 57/81 = 70.4% | 42/81 = 51.9% |
| D1-D5 and Overall pooled | 591 | 428/591 = 72.4% | 453/591 = 76.6% | 469/591 = 79.4% |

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
  (`/rob2-assess Assess risk of bias for {assess_outcome} defined as {assess_values_as_printed} in {slug}.`) and
  the same approval emulation (`rob2 review` answered `yes`, then "Approved." and nothing else). Every session loaded
  only the rob2-kit plugin and its MCP server (plus Claude Code's built-in agents-md).
- Input case folders are byte-identical to October's in all 105 cases.
- Differences from October, none of them changes to the harness: (1) Registry records were re-fetched live and differ from the October capture in metadata and site/administrative fields. The three records unavailable in October (hundscheid-2022, leader, monaleesa-2) were retrieved. (2) The rob2-kit
  MCP server was usually already connected when the session started (in October it was still starting), so some
  second turns reused the tools loaded in the first turn instead of searching for them again. The tool set was the
  same.
- Logs: `logs/<slug>/turn1.jsonl` and `turn2.jsonl` (stream-json), `review.txt` (the approval), `meta.json` (prompt,
  commit, timings, usage). Finalized bundles: `bundles/<slug>.rob2.zip`.
- Scripts: `run_case.py`, `run_all.py`, `score.py`, `repeats.sh`, `pack_repeat.py`.

Median 5.1 minutes per case. Usage over the run: about 530M tokens, almost all cache reads.
