# No-kit baseline: Claude Code, Sonnet 5.5 (Medium), repeat 1

Repeat 1 of 2 for run-to-run variability, run 2026-11-17 overnight with `repeats.sh`. Same setup as the
2026-10-14 no-kit baseline (`nokit-baseline-sonnet-5.5-medium-2026-10-14`): Claude Code 2.1.278 (pinned binary),
model claude-sonnet-5-5, effort medium, no rob2-kit, the same isolated scratch home, the same prompt and output-format
sentence (nokit-format.txt) and the same stop rule. Inputs are byte-identical to the October run in all 105 case
folders (each trial's folder as delivered, plus registry/<NCT>.md and the protocol and SAP PDFs from the October kit
run; nothing re-fetched; copies of the registry Markdown in registry-markdown/). Every session loaded only Read,
Glob and Grep, no MCP servers and no skills. All 105 complete in one turn; 0 "Continue." replies
(continues.csv).

Scored on Ali's 102 (atwine-2020, haney-2004, herrmann-2016 excluded) in results-102/ and on all 105 in
results-105/.

## Results on the 102

| scope | cells | exact | Low vs SC/High | all-Low baseline |
|---|---|---|---|---|
| D1-D5 pooled | 510 | 391/510 = 76.7% | 402/510 = 78.8% | 427/510 = 83.7% |
| Overall | 81 | 47/81 = 58.0% | 58/81 = 71.6% | 42/81 = 51.9% |
| D1-D5 and Overall pooled | 591 | 438/591 = 74.1% | 460/591 = 77.8% | 469/591 = 79.4% |

Files: results-102/ and results-105/ (model-domain-labels and model-signalling-answers as .xlsx and .csv,
accuracy.md), logs/<slug>/ (turn1.jsonl, final.md = the model's answer, meta.json), registry-markdown/, scripts.

Median 0.4 minutes per case. Usage over the run: about 6M tokens.
