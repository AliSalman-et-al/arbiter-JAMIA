# Revision 1 display changes

## Main displays

| Display and value | Before | After | Numerical source |
| --- | --- | --- | --- |
| Table 2 ARBITER runtime, median (IQR), minutes | 7.6 (6.1–10.5) | 7.2 (5.9–8.9) | [Resource display](../../analysis/output/tables/table5.csv) |
| Table 2 Direct prompting runtime, median (IQR), minutes | 0.5 (0.4–0.5) | 0.4 (0.4–0.5) | [Resource display](../../analysis/output/tables/table5.csv) |
| Table 2 ARBITER and Direct prompting runtime, mean (SD), minutes | — | 7.7 (2.3) and 0.4 (0.1) | [Resource summary](../../analysis/output/tables/process-summary.csv) |
| Table 2 paired mean runtime difference (95% CI), minutes | 11.0 (8.4–14.1) | 7.2 (6.9–7.5) | [Paired resource differences](../../analysis/output/tables/process-differences.csv) |
| Table 2 ARBITER and Direct prompting API equivalents, mean (SD), USD | — | 3.79 (0.45) and 0.10 (0.06) | [Resource summary](../../analysis/output/tables/process-summary.csv) |
| Table 2 ARBITER and Direct prompting API equivalents, median (IQR), USD | 3.78 (3.46–4.10) and 0.09 (0.07–0.13) | Same values | [API cost points](../../analysis/data-derived/api-cost-trials.csv) |
| Table 2 paired mean API equivalent difference (95% CI), USD | 3.68 (3.61–3.75) on median row | 3.68 (3.61–3.75) on mean row | [Paired resource differences](../../analysis/output/tables/process-differences.csv) |
| Table 2 complete image records | 14/14 (100%) | 14/14 (100.0%) | [Audit summary](../../analysis/output/tables/audit-summary.csv) |
| Figure 3 selection | 105 trials and 3 exclusions | 121 trial entries considered; 16 removed during selection, yielding 105 reports; 3 unsupported designs excluded, leaving 102 trials from 16 reviews | [Exclusions ledger](../../analysis/output/tables/trial-exclusions.csv) |

Runtime uses terminal harness `duration_ms` summed over recorded turns. The seconds ledger and raw-to-derived script are [harness-resources.csv](../../analysis/data-derived/harness-resources.csv) and [extract-harness-resources.R](../../analysis/extract-harness-resources.R). The revised [Table 2 CSV](../../analysis/output/tables/display-table2.csv) and [Word table](../../analysis/output/manuscript/Table2.docx) report the same cells. The regenerated results export also uses the Table 2 values. Figure 3 is available as [PDF](../../analysis/output/manuscript/Figure3.pdf), [PNG](../../analysis/output/manuscript/Figure3.png), and [TIFF](../../analysis/output/manuscript/Figure3.tiff). The legacy figure paths under `analysis/output/figures` are refreshed at the same time.

### Regenerated main-analysis snapshots

Compared with main at `288f055`, [results-sentences.md](../../analysis/output/manuscript/results-sentences.md) changes only the two runtime medians and IQRs and the paired mean runtime difference and confidence interval. The [main-analysis Word export](../../analysis/output/manuscript/Main-analysis.docx) changes the same paragraph and the Table 2 rows listed above. Table 2 adds runtime and API-equivalent mean (SD) rows, places both paired mean differences on those rows, and displays image completeness as 14/14 (100.0%). The Word export also embeds the revised Figure 3. All other paragraph text, table cells, and embedded figures match main.

## Figure 3 selection accounting

The considered count includes every documented entry reached in review table order. This includes successful replacements already counted among the 105 reports, failed replacement candidates, and multiple reports of the same RCT. The trial workbook lists 102 analyzed trials and 18 entries outside that set. Its exclusion sheet contains 7 unavailable entries that were replaced, 4 unavailable entries without replacements, 3 skipped replacement candidates, 1 duplicate, and 3 unsupported designs. The [benchmark README](../../rob2-meta-benchmark-set/README-FOR-ALI.md#L96) records an additional selection-stage duplicate, Heard 2023, an adverse-event report of the same STABILITY RCT as Getgood 2020. eTable 15 includes both duplicates.

**121 considered = 102 analyzed + 18 workbook exclusions + 1 additional duplicate.** The selection stage gives **121 − (7 + 4 + 3 + 2) = 105 reports obtained**. Design screening gives **105 − 3 = 102 trials from 16 reviews**. The main flow identifies one run per arm in the main analysis and two additional runs per arm in the repeatability sensitivity analysis (eTable 20).

## Supplement

The [number crosswalk](ETABLE-CROSSWALK.csv) preserves eTables 1–13 and lists the eight additions. Every cell of the new tables is in the [rebuilt Supplement](../../analysis/output/manuscript/Supplement.docx) and the corresponding `display-supplement-*.csv` exports in `analysis/output/tables`.

| Display | New values and source |
| --- | --- |
| eTable 14 | [102 trial selections and assessed results](../../analysis/output/tables/trial-selection.csv). The table shows both the published-label comparison and the assessed comparison, with 11 author-approved differences flagged. Label-result match counts are 33 same, 32 same inferred, 11 same with a rating covering several outcomes, 5 partly, 2 partly inferred, 5 different, 4 different inferred, and 10 unknown. The source field marks 42 of 102 as moved to the review outcome. |
| eTable 15 | [19 selection and exclusion records](../../analysis/output/tables/trial-exclusions.csv), including 7 unavailable entries replaced, 4 unavailable entries without replacements, 3 skipped replacement candidates, 2 duplicate reports, and 3 unsupported designs. |
| eTable 16 | [Sensitivity and specificity for two thresholds](../../analysis/output/tables/binary-classification.csv). For Human Review 1 at the Some concerns or High threshold, sensitivity is 129/233 and 91/233, and specificity is 271/277 and 265/277, in ARBITER and Direct prompting order. |
| eTable 17 | [Exact agreement by reference severity](../../analysis/output/tables/severity-stratified-agreement.csv). ARBITER minus Direct prompting differences for Low and Some concerns or High are +2.2 and +14.2 percentage points for Human Review 1, 0.0 and +20.1 for Human Review 2, and −4.4 and +12.0 for the published label. The published Low interval is −7.6 to −1.2 percentage points. |
| eTable 18 | [Less severe, more severe, equal and missing counts](../../analysis/output/tables/disagreement-direction.csv) for each arm and reference. |
| eTable 19 | [Same-result sensitivity](../../analysis/output/tables/same-result-published-agreement.csv). Across 76 trials and 380 domain cells, exact agreement is 306/380 versus 318/380, or −3.2 percentage points (95% CI −6.8 to 0.5). Weighted kappa is 0.431 versus 0.363. Available published Overall ratings cover 57 of the 76 trials. |
| eTable 20 | [Agreement by run](../../analysis/output/tables/repeat-reference-agreement.csv), [three paired matrices](../../analysis/output/tables/repeat-paired-differences.csv), [within-arm agreement](../../analysis/output/tables/repeat-within-arm-agreement.csv), [rule checks](../../analysis/output/tables/repeat-rule-checks.csv), [recorded override](../../analysis/output/tables/repeat-recorded-overrides.csv), [rating distributions](../../analysis/output/tables/repeat-rating-distributions.csv), and [runtime and cost](../../analysis/output/tables/repeat-resources.csv). Against Human Review 1, ARBITER agreement is 72.7%, 72.4%, and 72.7%. All-three equality is 88.8% and 91.0%, with Fleiss kappa 0.813 and 0.824. |
| eTable 21 | [TRIPOD-LLM reporting map](../../analysis/output/tables/display-supplement-tripod-llm-reporting-map.csv). |

## Source checks

- All 204 original prompts matched the structured assessed outcome and numerical anchor for the 102 trials. The audit removes the command prefix and the Direct prompting output-format instructions before comparison. The workbook's time point and label comparison fields also match the benchmark target ledger. See [prompt audit](../../analysis/data-derived/trial-prompt-audit.csv).
- eTable 14 reports the workbook’s published-label comparison verbatim in its own column. The assessed comparison appears in its own column and in the assessed result alongside the outcome, time point, and numerical result. The difference flag identifies the [11 comparisons Ali Salman approved on November 26, 2026](proposed-comparison-edits.csv).
- The [correction log](../../analysis/output/tables/trial-selection-corrections.csv) records the comparison approvals and identifies clerical fixes to trial names, review titles, and review fields. The seven JAMA SGLT2 records already contained DOI `10.1001/jama.2025.20834` in the workbook. Its value was verified and their blank specialty fields were filled with General medicine. The curated source workbook retains the original cells.
- The earlier supplement counts 43 moves among 105 obtained trials. The new table counts 42 among the 102 analyzed trials because Atwine was among the three unsupported designs excluded.
- The supplied repeatability point values and paired matrix ranges reproduced. Missing model labels, including in hypothetical future inputs, count as disagreement in exact agreement and are excluded from the Fleiss kappa computation.

## Unchanged displays

Compared with main at `288f055`, 73 retained CSV exports match cell for cell. The six existing CSV changes cover Table 2, the numerical resource summaries and contrasts, the prompt template command name, and display provenance. Main Tables 1 and 3, the standalone TRIPOD-LLM map, and all 43 physical Word tables in existing eTables 1–13 match their prior cells. This includes the independent-review agreement in eTable 3 and the published-label agreement over all 510 cells in eTable 7.

The end-to-end R build, publication rebuild, testthat suite (215 checks), and `verify-output.R` passed. The publication rebuild checked Word-to-HTML cell parity, and eTables 14 and 15 also matched their publication CSV cells. Figure 3 was checked visually in PNG and exported in PDF and 600-dpi TIFF. Figures 4 and 5 retained identical PDF pixels.

## Publication table exports

- eTable 14 [Trial selection and assessed results](../../analysis/output/tables/display-supplement-trial-selection-and-assessed-results.csv)
- eTable 15 [Trials outside the analysis set and replacements](../../analysis/output/tables/display-supplement-trials-outside-the-analysis-set-and-replacements.csv)
- eTable 16 [Sensitivity and specificity](../../analysis/output/tables/display-supplement-sensitivity-and-specificity-by-reference.csv)
- eTable 17 [Severity-stratified agreement](../../analysis/output/tables/display-supplement-exact-agreement-by-reference-rating-severity.csv)
- eTable 18 [Direction of disagreement](../../analysis/output/tables/display-supplement-direction-of-disagreement-by-reference.csv)
- eTable 19 [Same-result agreement](../../analysis/output/tables/display-supplement-agreement-with-published-labels-covering-the-same-result.csv)
- eTable 20A [Exact agreement by run](../../analysis/output/tables/display-supplement-etable-20-a-exact-agreement-by-run.csv)
- eTable 20B paired matrices for [Human Review 1](../../analysis/output/tables/display-supplement-etable-20-b-paired-run-differences-against-human-review-1.csv), [Human Review 2](../../analysis/output/tables/display-supplement-etable-20-b-paired-run-differences-against-human-review-2.csv), and [published labels](../../analysis/output/tables/display-supplement-etable-20-b-paired-run-differences-against-published-label.csv)
- eTable 20C [Within-arm agreement](../../analysis/output/tables/display-supplement-etable-20-c-within-arm-agreement.csv)
- eTable 20D [Rule checks](../../analysis/output/tables/display-supplement-etable-20-d-rule-checks.csv)
- eTable 20E [Rating distributions](../../analysis/output/tables/display-supplement-etable-20-e-rating-distributions.csv)
- eTable 20F [Runtime and cost](../../analysis/output/tables/display-supplement-etable-20-f-runtime-and-api-list-price-equivalents.csv)
- eTable 21 [TRIPOD-LLM map](../../analysis/output/tables/display-supplement-tripod-llm-reporting-map.csv)
