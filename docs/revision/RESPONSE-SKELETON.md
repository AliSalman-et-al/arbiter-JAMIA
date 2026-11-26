# Co-author response skeleton for Ali Salman

Quotes reproduce the supplied comment summaries. Bullets describe the changes to report after Ali has applied the manuscript edits. Paired values are in ARBITER then Direct prompting order unless a change from one arm to the other is explicitly described.

## 1. Inspectability

> Inspectability: cited evidence support untested; add an audit OR present inspectability as a design feature and tone down title and conclusion.

- **Change** — Retitle and cut the claim that the record lets reviewers trace the rating. Describe the record’s links among ratings, answers, reasoning, and cited evidence as a design feature. Evidence support was unaudited.
- **Where** — Title, Abstract Conclusion, Methods Measures, Discussion Limitations, Conclusion, and Table 2. Retain the Discussion’s future research on evidence support and detection of omitted concerns.
- **Evidence** — Table 2 documents structural verification, required-answer citation coverage, and binding fields. [display-table2.csv](../../analysis/output/tables/display-table2.csv)

## 2. Human reviews

> Human reviews: explain how discrepancies between the two reviewers were resolved; without a third reviewer the reference is not truly independent.

- **Change** — Original ratings were deliberately unreconciled, with no third reviewer. Both reviews serve as separate references. Later blinded label choices were a separate analysis using original-run labels.
- **Where** — Methods Benchmark and Reference Assessments, Discussion Limitations, Figure 3 and the terminology pass across the manuscript.
- **Disclosure** — Human Review 1 was Ali Salman and Human Review 2 was Zaid Anwar, both authors and ARBITER developers. They used the same captured records and were blinded to benchmark construction and labels. Name the external team member who prepared the benchmark, extracted published labels, and set the assessed results. Shared conventions, such as interpreting the dated-analysis-plan question, could favor agreement with the human reviews. Published labels originated with the source reviews.
- **Key numbers** — Between-review agreement 388/510 (76.1%), weighted kappa 0.59, eTable 3. [eTable 3 CSV](../../analysis/output/tables/display-supplement-agreement-with-independent-human-reviews.csv)

## 3. Trial selection and targets

> Trial selection and targets: replacement rule, who chose the assessed result, whether the published label refers to it; per-trial table.

- **Change** — Describe selection in review table order and replacement by the next eligible trial with an obtainable report. Keep duplicate trials once. Attribute result selection to the named external team member. Describe the primary outcome rule, the use of another result if that was the one the review rated, and the pooled-outcome inference when the rated result was unspecified. Show each assessed result and published-label alignment. eTable 14 shows both comparisons and flags the 11 differences approved by Ali Salman. [Comparison audit trail](proposed-comparison-edits.csv)
- **Where** — Methods Benchmark and Reference Assessments, Results Benchmark and Agreement with Published Labels, Figure 3, eTable 14 per-trial listing, eTable 15 exclusions and replacements, eTable 19 same-result sensitivity.
- **Key numbers** — 121 entries considered, 105 reports obtained, 3 unsupported designs excluded, 102 trials from 16 reviews analyzed. The selection ledger counts 7 unavailable and replaced, 4 unavailable without replacement, 3 skipped replacement candidates, and 2 duplicate reports. [trial-exclusions.csv](../../analysis/output/tables/trial-exclusions.csv) · [display-table1.csv](../../analysis/output/tables/display-table1.csv)
- **Key numbers** — 42 assessed results moved from the trial primary outcome to the review-rated result. Published-label coverage was 76 same, 7 partly, 9 different, 10 unknown. Same-result agreement 306/380 versus 318/380 across 76 trials, −3.2 percentage points (95% CI −6.8 to 0.5). [trial-selection.csv](../../analysis/output/tables/trial-selection.csv) · [eTable 19 CSV](../../analysis/output/tables/display-supplement-agreement-with-published-labels-covering-the-same-result.csv)
- **Author inputs** — Correct workbook Notes attribution. [Workbook Notes](../../analysis/data-curated/trial-selection.xlsx)

## 4. Repeatability and document access

> Repeatability: stochastic outputs; make deterministic or add repeat runs; describe how direct prompting accessed the documents.

- **Change** — Claude Code offers no temperature or seed control. Keep the original runs used for blinded choices as the main analysis. Add two runs per arm on November 17, 2026, using the same Claude Code 2.1.278, reported model identifier, effort, prompts, and evaluated ARBITER revision. Report post hoc sensitivity over all nine pairings and within-arm agreement.
- **Document access** — Trial files in Direct prompting’s working directory, accessed with Read, Glob, and Grep. Native PDF reads. Registry text, protocols, and statistical analysis plans from ARBITER retrieval. Same captured records supplied to human reviewers.
- **Where** — Methods Benchmark and Statistical Analysis, Abstract and Results, Discussion, Figure 3, eTable 20.
- **Key numbers** — Paired difference ranges in percentage points: Human Review 1 +6.7 to +8.0 and Human Review 2 +3.5 to +6.5, all intervals above zero. Published labels −2.4 to −0.6, all intervals including zero. [repeat-paired-differences.csv](../../analysis/output/tables/repeat-paired-differences.csv)
- **Key numbers** — All-three equality 88.8% versus 91.0%, Fleiss kappa 0.813 versus 0.824. Largest shortfall for ARBITER in deviations from intended interventions (79.4% versus 89.2% all-three equality). Rerunning ARBITER changed roughly one cell in twelve relative to the original run. Direct prompting had 65, 51, and 65 rule breaks. ARBITER had one recorded domain override in the second repeat. [repeat-within-arm-agreement.csv](../../analysis/output/tables/repeat-within-arm-agreement.csv) · [repeat-rule-checks.csv](../../analysis/output/tables/repeat-rule-checks.csv) · [repeat-recorded-overrides.csv](../../analysis/output/tables/repeat-recorded-overrides.csv)

## 5. Threshold metrics and sources of the gain

> Results: add sensitivity/specificity for non-Low and High; show in Results the numbers behind the Discussion's statements on where the gain comes from.

- **Change and location** — Add sensitivity and specificity for Some concerns or High and for High against each reference (Methods, Results, eTable 16). Add stratified exact agreement and direction of disagreement in Results (eTables 17–18). Update Discussion L55 to use stratum estimates and scope the gain interpretation to the human reviews. Support the Conclusion with direction counts.
- **Key numbers** — Sensitivity for Some concerns or High: 129/233 versus 91/233 for Human Review 1, 118/164 versus 86/164 for Human Review 2, and 55/83 versus 42/83 for published labels. Specificity and High-threshold counts for every reference are in eTable 16. All High sensitivity contrasts have intervals spanning zero. [eTable 16 CSV](../../analysis/output/tables/display-supplement-sensitivity-and-specificity-by-reference.csv)
- **Key numbers** — Exact-agreement differences for Some concerns or High and Low, respectively, were +14.2 and +2.2 percentage points for Human Review 1 and +20.1 and 0.0 for Human Review 2. For published labels they were +12.0 and −4.4, with a 95% CI of −7.6 to −1.2 for published Low. [eTable 17 CSV](../../analysis/output/tables/display-supplement-exact-agreement-by-reference-rating-severity.csv)
- **Key numbers** — Less-severe disagreements fell by 29 against each human review. This accounts for 29/39 (about 74%) and 29/33 (about 88%) of the respective net gains in exact matches. [disagreement-direction.csv](../../analysis/output/tables/disagreement-direction.csv)

## 6. Disagreements, limitations, and resources

> Discussion: own error analysis of disagreements; main threats in limitations; cost and efficiency.

- **Change and location** — Acknowledge in Discussion that case-level reasons for disagreements were not coded. Point to quantitative breakdowns in eTables 6, 13, 17, and 18. Leave case-level reason coding with external reviewers to future work.
- **Limitations** — Unreconciled reviews, developer-reviewers and shared conventions, developers running the evaluation, reporting order set after analysis, possible model training exposure to trials or reviews, and mismatched or uncertain published-label targets. Include unaudited evidence support, one original run per arm with repeats as sensitivity, subscription costs expressed as list-price equivalents, and no measurement of human checking time.
- **Key numbers** — 26/102 published labels cover a partly matching, different, or unknown result. Median model-turn time 7.2 versus 0.4 minutes per trial. Median API list-price equivalents US$3.78 versus US$0.09 per trial. Ref. 2 reports a mean of 358 staff minutes per study in another review, including double assessment and consensus. Context for human effort only. [trial-selection.csv](../../analysis/output/tables/trial-selection.csv) · [display-table2.csv](../../analysis/output/tables/display-table2.csv) · [Crocker et al., manuscript ref. 2](https://pubmed.ncbi.nlm.nih.gov/37364620/)

## 7. Reporting and availability

> Reporting: TRIPOD-LLM map, list of 102 trials, archived release of code and outputs, ethics/funding/COI/contribution statements.

- **Change and location** — Cite the TRIPOD-LLM map from Methods (eTable 21) and the 102 analyzed trials from Methods and Data Availability (eTable 14). [eTable 21 CSV](../../analysis/output/tables/display-supplement-tripod-llm-reporting-map.csv) · [trial-selection.csv](../../analysis/output/tables/trial-selection.csv)
- **Availability** — ARBITER code on GitHub. Cite the exact evaluated revision and specify actual access to study outputs in Data Availability. No Zenodo deposit or separate analysis repository release. Trial reports identified in eTable 14 with access via publishers. [ARBITER repository](https://github.com/AliSalman-et-al/ARBITER/) · [ANALYSIS-PLAN.md](../../ANALYSIS-PLAN.md)
- **Declarations** — Ethics approval deemed unnecessary for public data. No funding. Current declaration records no competing interests. Confirm disclosure of the authors’ developer-reviewer roles as a non-financial interest. Add author-supplied CRediT roles. [Curated reporting checklist](../../analysis/data-curated/reporting-checklist.csv) · [author checks](../../analysis/output/manuscript/TRIPOD-LLM-author-checks.md)

## 8. Table 2 runtime and text-span count

> Table 2: check runtime mean difference and text-span count.

- **Change and location** — Replace earlier wall-clock estimates with summed recorded model-turn time in Table 2, Abstract, and Results. Align Methods and Table 2 legend. Show median (IQR) and mean (SD), with paired mean contrasts on mean rows.
- **Key numbers** — Runtime medians (IQR) 7.2 (5.9 to 8.9) versus 0.4 (0.4 to 0.5) minutes per trial, means (SD) 7.7 (2.3) versus 0.4 (0.1), paired mean difference 7.2 minutes (95% CI 6.9 to 7.5). [display-table2.csv](../../analysis/output/tables/display-table2.csv) · [process-differences.csv](../../analysis/output/tables/process-differences.csv)
- **Count check** — Table 2 reports 1,407/1,407 text spans with complete binding fields. Results and eTable 12 separately count 1,407 paired signaling-answer components per human review. Retain both. [audit-summary.csv](../../analysis/output/tables/audit-summary.csv) · [eTable 12 CSV, pooled paired counts](../../analysis/output/tables/display-supplement-signalling-answer-agreement.csv) · [signalling-differences.csv](../../analysis/output/tables/signalling-differences.csv)
