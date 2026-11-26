#!/bin/zsh
# Repeat runs for run-to-run variability (Ali, 2026-11-16): two more independent runs of ARBITER
# (rob2-kit 2848c79) and of direct prompting on all trials, same setup as the 2026-10-12/14 originals:
# Claude Code 2.1.278 (pinned binary), claude-sonnet-5-5 medium, same isolated claude-home, same
# prompts and inputs. Kit reps run side by side (2 jobs each), then the no-kit reps (3 jobs each).
# Each step resumes (finished cases are skipped). Progress: ~/rob2-bench-repeats.log
cd "$(dirname "$0")/.." || exit 1
export PATH=$HOME/rob2-claude-2.1.278-bin:$PATH
PY=../../.venv/bin/python; LOG=~/rob2-bench-repeats.log
say() { echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> $LOG; }
say "chain start, $(claude --version)"
$PY bench/run_all.py --jobs 2 --bench ~/rob2-bench-sonnet-rep1 &
sleep 10
$PY bench/run_all.py --jobs 2 --bench ~/rob2-bench-sonnet-rep2 &
wait
for r in 1 2; do say "kit rep$r: $(ls ~/rob2-bench-sonnet-rep$r/cases/*/.rob2-kit/finalized/*.rob2.zip 2>/dev/null | wc -l | tr -d ' ') finalized"; done
$PY bench/run_all.py --nokit --jobs 3 --bench ~/rob2-bench-nokit-sonnet-rep1 --model claude-sonnet-5-5 --effort medium
say "nokit rep1 done"
$PY bench/run_all.py --nokit --jobs 3 --bench ~/rob2-bench-nokit-sonnet-rep2 --model claude-sonnet-5-5 --effort medium
say "nokit rep2 done"
say "chain done"
