METHODS_APPENDIX <- c(
  'Algorithms and validation'=paste('The official 22 August 2019 RoB 2 algorithms cover randomization, deviations from intended interventions (effect of assignment), missing outcome data, outcome measurement and selection of the reported result. Required missing or not-applicable answers invalidate a nonempty question path; absent ratings or wholly absent answer sets are unevaluable. Checks compare each source with the rating implied by its own answers. Proposed and adopted ARBITER ratings are checked separately because a documented override is permitted. No domain overrides were recorded. Source occurrence and structural verification do not establish that evidence supports an answer.'),
  'Benchmark and supplied inputs'=paste('The source set contained 105 trials from 16 purposively selected reviews. Three unsupported designs, Atwine, Haney and Herrmann, were excluded, leaving 102 trials and 510 domain cells. The author confirms Atwine is unsupported despite its incorrect stored design classification; no more specific subtype is established. Reviews were selected across specialties using Europe PMC, prioritizing recent highly cited reviews in high-ranking journals with extractable RoB 2 labels. Search dates and ranking records are unavailable. Within reviews, selection followed table order, up to seven obtainable eligible trials, with availability-dependent replacement and deduplication. This is not a representative sample.'),
  'Targets and input parity'=paste('Before the runs, 43 of 105 trial-primary targets were revised toward the results underlying the published labels. Final tasks specified outcome, comparison, time point and numerical result. Some published labels covered broader, different or uncertain targets; no target-matching filter was applied. Both arms received the same captured trial inputs, with availability varying by trial. Unassisted received captured registry copies and documents acquired during the ARBITER run, rather than new retrievals. The supplied De Waal registry record concerned another trial. Equal inputs therefore do not establish completeness or correctness. The repository trial index retains full targets and source records.'),
  'Blinded expert assessment'=paste('Two blinded published researchers from BEACON Lab independently rated all five domains for all 102 trials without AI, freezing ratings and signalling answers before offered labels. They received the same trial materials and task targets as the arms, including available supplements and ClinicalTrials.gov records, with access to Cochrane guidance. Individual qualifications, prior experience, calibration and multi-outcome conventions remain unprovided. Each expert subsequently chose the most defensible of three labels in cell-randomized order without identities or rationales. Credit follows label equality. Conditional analyses retain the 80 cells where the arms differed; the agreed-choice estimate further retains 60 equal expert choices. The remaining 20 choices split. Expert-specific choices use all 80 cells. The split-loss sensitivity counts splits against ARBITER without assigning Unassisted wins. Later revised ratings were collected but are not analyzed in this focused report.'),
  'Signalling mapping and eligibility'=paste('The 22 semantic ARBITER question identifiers map to the official numbered questions; Unassisted identifiers are already numbered. An answer component is an explicitly named outcome or other part of an answer; a bare answer code has one unnamed component. Names are lowercased and trimmed. Matching requires the same trial, domain, question and component. Scalar answers are not broadcast across components. Missing, inactive, not-applicable, unresolved and unmatched components are excluded. The eligibility panel records exclusions. Absolute agreement uses each source-specific eligible set. Paired differences use the intersection evaluable in both arms. Five-level agreement distinguishes yes, probably yes, no, probably no and no information. Collapsed agreement combines yes/probably yes and no/probably no, retaining no information. The pooled answer group includes all five domains, not a derived Overall rating.'),
  'Exploratory diagnostic checks'=paste('Overall ratings are derived as the worst of the five independent expert domain ratings, without optional escalation for multiple Some concerns domains. They are not directly rated expert Overall judgments or an independent sixth domain. Comparisons retain all 102 trials and both model arms; Published Overall is not included. The post hoc rules-only diagnostic replaces Unassisted ratings that contradict their own signalling answers with the algorithm-implied rating. Invalid paths, missing answers and all other ratings remain unchanged. The 26 changed labels and pooled expert agreement before and after recomputation are descriptive checks, not an ablation or a causal estimate of the rule engine.'),
  'Inference'=paste('All intervals use 10,000 percentile bootstrap replicates, seed 20261018. Trials are sampled within each of the 16 fixed reviews, carrying both arms and all domains together. Paired contrasts share weights; interval endpoints use type 7 quantiles. Intervals describe trial variation conditional on these reviews, experts and observed runs. They do not sample new reviews, experts or model runs. No P values or multiplicity adjustments are used. Exact agreement is reported before linearly weighted Cohen κ. The All-Low rule shows the contribution of label prevalence.'),
  'Reading the displays'=paste('Figure 1 separates model interpretation from software checks; the audit file contains source identifiers and selected evidence, not complete source documents. Interactive target approval belongs to the general workflow and was not tested in the benchmark. In Figure 2, AVATAR is an illustrative model assessment whose rationales were not independently validated. A No information answer about a dated analysis plan contributes to Some concerns; absence of a plan alone does not establish selective reporting. The displayed P value is compatible with chance but does not establish adequate randomization. The simplified Overall rule omits permitted escalation when multiple Some concerns domains substantially lower confidence in the result. Five-level signalling coding distinguishes yes, probably yes, no, probably no and no information; collapsed coding merges definite and probable answers, retaining no information. Independent ratings, subsequent blinded label choices and derived Overall ratings are distinct.'),
  'Reporting scope'='Reporting order was adopted after analysis on 23 October 2026 without a formal primary, secondary or confirmatory hierarchy. On 26 October 2026, the author approved a focused report and deletion of redundant code and exports. Expert averages, agreed-reference restrictions, extra source contrasts, binary and extra unweighted metrics, post-exposure summaries, all-disputed choices and strictness/directional strata are omitted. Duplicate supplementary figures, repeated tables and the printed complete AVATAR trace are removed. The author subsequently removed the benchmark-target table and exploratory-diagnostic table family, including rules-only recomputation, from the supplement. Benchmark records and diagnostic numerical exports remain in the repository. Complete paired question contrasts and the current linked AVATAR records remain available. The complete earlier release is recoverable at git revision 54645d75e7a8b32bbf09968893e7be45faa4cab4. Retained estimands, eligibility, numerical results and uncertainty are unchanged. This reduction does not establish prospective specification.',
  'Evidence records and source verification'=paste('ARBITER retains captured documents, versioned extracted text, selected evidence, signalling answers and proposed/adopted ratings. Table 2 section C reports 1,538/1,538 active required answers citing evidence, 1,407/1,407 text spans with complete binding fields, 14/14 image records with complete fields, and 102/102 exported records passing verification. Text selection uses returned passage references, page/line ranges or copied text as a locator. Copied text must match the captured source; unmatched or ambiguous selections are rejected. Software stores the captured source slice with source identity, page and character offsets. The structural audit counts distinct cited records in current active answers, excluding superseded histories. Text spans require quotation, source/version identity and valid page/offset records. Visual records require a captured source, page, PNG hash, valid region and transcription. Image transcriptions are model-written. The audit did not independently re-extract quotations or judge their relevance, completeness or support. Assessment-file verification is a separate structural check. Unassisted evidence traces were unavailable. The repository AVATAR answer and evidence CSVs retain the worked example without duplicating its full trace here.'),
  'Runtime and API equivalents'=paste('Runtime sums recorded model-turn elapsed durations. API list-price equivalents use frozen 18 October 2026 rates in US dollars per million tokens. Sonnet uncached input 2.00, one-hour cache write 4.00, five-minute write 2.50, cache read 0.10 and output 10.00. Output includes thinking tokens. Main-thread events are deduplicated by message identity within turn; synthetic zero-usage events are excluded. Additional-call usage is total recorded model usage minus terminal usage, using one-hour cache writes for the main reconstruction. Equivalents sum the rate-weighted tokens over recorded calls and divide by one million. Routing was global without a geographic multiplier. Runs used a subscription, so equivalents are not expenditure. Source summaries include medians and IQRs and means and standard deviations. Paired contrasts compare means. Alternative five-minute cache-write assumptions, reconstruction bounds and signed token gaps are retained in the linked current API ledgers. Human review time was not measured.'))
RUN_PROVENANCE <- c(
  'Both arms used claude-sonnet-5-5 at medium effort in Claude Code 2.1.278. The original run assessed each trial once per arm. Each arm was run twice more with the same settings for the post hoc repeatability analysis (eTable 13). The original ARBITER run was on 12 October 2026 and the original direct prompting run on 14 October. Immutable model-snapshot identity across dates was not established. Isolated settings disabled memory and external connectors. The protocol allowed Continue at most twice per phase without coaching. Direct prompting received the task and fixed output-format instruction without RoB 2 guidance. ARBITER additionally received the packaged assessment instructions, RoB 2 guidance and software tools.',
  'The evaluated revision was 2848c7926a2acc25402345a42be39d695a99861a; public ARBITER 1.0.0 is 2f549ae30f056ff441ea61a04b719968716f2219. Findings concern the evaluated revision. Development included ten prostate-cancer trials and synthetic cases. Benchmark non-use in development is author-attested; complete exposure, prompt-selection and version-freeze histories remain pending.')
SUPPLEMENT_TEMPLATE_SPECS <- list(
  c('Source meta-analyses and benchmark composition','benchmark-set'),
  c('Pooled distribution of domain ratings','label-distributions'),
  c('Agreement with independent human reviews','expert-agreement'),
  c('Agreement under four metrics','four-metrics'),
  c('Model agreement relative to human agreement','relative-human-agreement'),
  c('Pooled category disagreements','category-disagreements'),
  c('Agreement with Published labels','published-agreement'),
  c('Distribution of ratings by source','rating-distribution'),
  c('Overall judgment agreement','overall-agreement'),
  c('Overall judgment availability','overall-availability'),
  c('Signalling eligibility counts','signalling-eligibility'),
  c('Signalling-answer agreement','signalling-agreement'),
  c('Paired signalling-answer differences by question','paired-question'),
  c('Trial selection and assessed results','trial-selection'),
  c('Trials outside the analysis set and replacements','trial-exclusions'),
  c('Sensitivity and specificity by reference','binary-classification'),
  c('Exact agreement by reference rating severity','severity-stratified-agreement'),
  c('Direction of disagreement by reference','disagreement-direction'),
  c('Agreement with published labels covering the same result','same-result-published-agreement'),
  c('Repeatability sensitivity analysis','repeatability'))
# Keep the circulated rendering slots so existing Word table designs can be reused.
# Each family lists its title and rendering slots in panel order.
SUPPLEMENT_SPECS <- list(
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[1]][1],slots=1L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[14]][1],slots=14L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[15]][1],slots=15L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[2]][1],slots=2L),
  list(title='Agreement with the human reviews and relative to their agreement with each other',slots=c(3L,5L)),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[4]][1],slots=4L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[6]][1],slots=6L),
  list(title='Sources of the agreement differences: direction, detection, and severity',slots=c(18L,16L,17L)),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[7]][1],slots=7L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[8]][1],slots=8L),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[19]][1],slots=19L),
  list(title='Overall judgment agreement and availability',slots=c(9L,10L)),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[20]][1],slots=20L),
  list(title='Signalling-answer eligibility and agreement',slots=c(11L,12L)),
  list(title=SUPPLEMENT_TEMPLATE_SPECS[[13]][1],slots=13L))
SUPPLEMENT_ORDER <- unlist(lapply(SUPPLEMENT_SPECS,`[[`,'slots'))
supplement_heading <- function(e) paste0('eTable ',e$number,e$panel,'. ',e$title)
clean_display <- function(x) {
  for(k in names(x)) {
    if(is.logical(x[[k]])) x[[k]] <- ifelse(x[[k]],'Yes','No')
    x[[k]] <- if(is.numeric(x[[k]])) vapply(x[[k]],function(v) if(!is.finite(v)) '—' else if(v==trunc(v)) format(v,trim=TRUE,scientific=FALSE) else fmt_number(v),character(1)) else as.character(x[[k]])
    x[[k]][is.na(x[[k]])] <- '—'
    x[[k]] <- fmt_process_text(reader_label(x[[k]]))
  }
  headers <- gsub('_',' ',names(x),fixed=TRUE)
  names(x) <- paste0(toupper(substr(headers,1L,1L)),substring(headers,2L))
  x
}
expert_display <- function(x) {
  x$value <- vapply(seq_len(nrow(x)),function(i) {
    r <- x[i,]
    if(r$metric=='accuracy' && grepl(' minus ',r$source)) return(paste0(fmt_number(100*r$estimate,1),' ',fmt_ci(100*r$lower,100*r$upper,1)))
    fmt_estimate(r,r$metric=='accuracy')
  },character(1))
  x |> select(adjudicator,domain,source,n,metric,value) |>
    pivot_wider(names_from=metric,values_from=value) |>
    rename(Reference=adjudicator,Domain=domain,Source=source,N=n,`Exact agreement or difference (95% CI)`=accuracy,`Weighted κ or difference (95% CI)`=kappa) |>
    mutate(Reference=if_else(Reference %in% c('1','2'),paste('Expert',Reference),Reference))
}
published_supplement <- function() {
  x <- read_display('agreement-meta') |> filter(domain!='Overall',metric %in% c('accuracy','kappa')) |>
    mutate(source=reader_label(arm))
  x$source <- sub(' [(]Sonnet.*','',x$source)
  d <- read_display('agreement-meta-differences') |> filter(domain!='Overall',metric %in% c('accuracy','kappa'),
    comparison=='ARBITER (Sonnet 5.5) minus Unassisted (Sonnet 5.5)') |>
    mutate(source='ARBITER minus Unassisted',n=if_else(domain=='D1-D5',510L,102L),count=NA_integer_)
  bind_rows(x,d) |> mutate(adjudicator='Published') |> expert_display() |> select(-Reference)
}
independent_supplement <- function() {
  x <- read_display('independent-estimates') |> filter(domain!='Overall',adjudicator %in% c('1','2'))
  d <- read_display('independent-differences') |> filter(domain!='Overall',adjudicator %in% c('1','2'),comparison=='ARBITER minus Unassisted') |> mutate(source=comparison,count=NA_integer_)
  r <- read_display('expert-reliability') |> filter(domain!='Overall') |> mutate(adjudicator='Expert-to-expert',source='Expert 2')
  expert_display(bind_rows(x,d,r))
}
label_distribution_display <- function() {
  x <- read_display('severity-distribution') |> filter(population=='D1-D5')
  x$value <- fmt_fraction(x$count,x$n)
  x |> select(source,label,value) |> pivot_wider(names_from=label,values_from=value) |> rename(Source=source)
}
category_disagreements <- function() {
  x <- read_display('independent-confusion') |> filter(source %in% c('ARBITER','Unassisted'),domain!='Overall',adjudicator %in% c('1','2')) |>
    group_by(adjudicator,source,reference,predicted) |> summarise(n=sum(n),.groups='drop') |>
    complete(adjudicator,source,reference=LABELS,predicted=c(LABELS,'Missing'),fill=list(n=0L))
  x |> pivot_wider(names_from=predicted,values_from=n) |>
    mutate(adjudicator=paste('Expert',adjudicator)) |>
    rename(Reference=adjudicator,Source=source,`Expert rating`=reference) |>
    select(Reference,Source,`Expert rating`,all_of(c(LABELS,'Missing')))
}
signalling_supplement <- function() {
  x <- read_display('signalling-estimates') |> filter(group %in% c('Overall',paste0('D',1:5)))
  x$value <- fmt_estimate(x,TRUE)
  x <- x |> select(adjudicator,group,level,source,value) |> pivot_wider(names_from=source,values_from=value)
  d <- read_display('signalling-differences') |> filter(group %in% c('Overall',paste0('D',1:5))) |>
    transmute(adjudicator,group,level,`Paired N`=n,`Paired difference (95% CI)`=paste0(fmt_number(100*estimate,1),' ',fmt_ci(100*lower,100*upper,1)))
  left_join(x,d,by=c('adjudicator','group','level')) |>
    mutate(adjudicator=paste('Expert',adjudicator),group=if_else(group=='Overall','Pooled',group),level=if_else(level=='five','Five-level','Collapsed')) |>
    rename(Reference=adjudicator,Domain=group,Coding=level) |> select(Reference,Domain,Coding,ARBITER,Unassisted,everything())
}
paired_question_display <- function() {
  x <- read_display('signalling-differences') |> filter(grepl('^[1-5][.][0-9]+$',group))
  sizes <- x |> group_by(adjudicator,group) |> summarise(rows=n(),denominators=n_distinct(n),.groups='drop')
  stopifnot(all(sizes$rows==2L),all(sizes$denominators==1L))
  x$value <- paste0(fmt_number(100*x$estimate,1),' ',fmt_ci(100*x$lower,100*x$upper,1))
  x$value[x$n==0L] <- 'Not evaluable'
  x |> select(adjudicator,group,n,level,value) |> pivot_wider(names_from=level,values_from=value) |>
    arrange(adjudicator,as.numeric(group)) |> mutate(adjudicator=paste('Expert',adjudicator)) |>
    rename(Reference=adjudicator,Question=group,`Paired N`=n,`Five-level difference (95% CI)`=five,`Collapsed difference (95% CI)`=collapsed)
}
supplement_entries <- function(inputs) {
  eligibility <- read_display('signalling-eligibility') |> mutate(adjudicator=paste('Expert',adjudicator)) |>
    rename(Reference=adjudicator,Source=source,Domain=domain,Evaluable=evaluable,Reason=reason,N=count) |> clean_display()
  data <- list(benchmark_table(inputs),label_distribution_display(),independent_supplement(),NULL,NULL,
    category_disagreements(),published_supplement(),NULL,NULL,NULL,eligibility,
    signalling_supplement(),paired_question_display(),trial_selection_display(),
    read_display('trial-exclusions'),
    revision_pair_display('binary-classification',c('reference','positive_class','measure')),
    revision_pair_display('severity-stratified-agreement',c('reference','stratum')),
    clean_display(read_display('disagreement-direction')),
    same_result_display(),list())
  entries <- vector('list',length(SUPPLEMENT_TEMPLATE_SPECS))
  for(number in seq_along(SUPPLEMENT_SPECS)) {
    slots <- SUPPLEMENT_SPECS[[number]]$slots
    for(j in seq_along(slots)) {
      i <- slots[j]
      entries[[i]] <- list(number=number,panel=if(length(slots)>1L) LETTERS[j] else '',
        title=SUPPLEMENT_TEMPLATE_SPECS[[i]][1],source=SUPPLEMENT_TEMPLATE_SPECS[[i]][2],data=data[[i]])
    }
  }
  entries
}
SUPPLEMENT_HTML <- new.env(parent=emptyenv())
SUPPLEMENT_HTML$tables <- list()
supplement_display_slug <- function(title) tolower(gsub('[^A-Za-z0-9]+','-',title))
add_paginated_table <- function(doc,x,title,note='',rows_per_page=18L) {
  x <- reader_table(x)
  readr::write_csv(x,paste0('output/tables/display-supplement-',supplement_display_slug(title),'.csv'),na='')
  if(!nrow(x)) return(manuscript_par(doc,'No rows.'))
  groups <- split(seq_len(nrow(x)),ceiling(seq_len(nrow(x))/rows_per_page))
  for(k in seq_along(groups)) {
    if(k>1L) doc <- officer::body_add_break(doc) |> manuscript_par(paste0(title,' (continued ',k,')'),style='heading 2')
    tab <- house_table(x[groups[[k]],,drop=FALSE],note)
    SUPPLEMENT_HTML$tables[[length(SUPPLEMENT_HTML$tables)+1L]] <- gt::as_raw_html(tab,inline_css=FALSE)
    doc <- add_gt(doc,tab)
  }
  doc
}
supplement_note <- function(e) {
  specific <- switch(e$source,
    'benchmark-set'='DOI, digital object identifier; SC, Some concerns. Published domain counts pool five domains per trial, ordered Low / SC / High. Overall given indicates whether a Published Overall judgment was recorded.',
    'published-agreement'='Pooled N=510; each domain N=102. All-Low rates every cell Low. Exact agreement is n/N (%); paired differences are percentage points. Kappa is linearly weighted Cohen\'s kappa; its differences are in coefficient units. A dash indicates an undefined or omitted value.',
    'expert-agreement'='Human reviews were recorded before blinded label choices. Pooled N=510; each domain N=102. Between-review rows compare the human reviews. Exact agreement is n/N (%); differences are percentage points. Kappa is linearly weighted Cohen\'s kappa; its differences are in coefficient units.',
    'label-distributions'='Values are n/N (%), with 510 cells per source. Category disagreements appear in eTable 7. References are not treated as error-free.',
    'category-disagreements'='Rows give human-reference ratings; columns give model predictions, including missing predictions. Counts sum to 510 per review/arm pair. Disagreements are not verified errors.',
    'signalling-eligibility'='Counts are answer components, not trials. Eligibility requires matching trial, domain, question and component. Exclusion reasons are mutually exclusive within each source comparison; paired contrasts use the intersection.',
    'paired-question'=paste('Differences are ARBITER minus Direct prompting percentage points among components evaluable in both arms. Not evaluable indicates no paired components. Five-level coding keeps all answers separate; collapsed coding merges yes/probably yes and no/probably no, retaining no information.',CI_NOTE),
    'trial-selection'='Moved indicates whether the workbook identifies the assessed result as the review outcome. The numerical result retains the source wording and notation. The published-label comparison is transcribed from the workbook. A blank in that column indicates that the workbook has no comparison recorded. The assessed comparison uses the workbook comparison by default. Yes in the difference column marks the 11 author-approved exceptions.',
    'binary-classification'=paste('Missing model ratings count as incorrect. Differences are percentage points.',CI_NOTE),
    'severity-stratified-agreement'=paste('Net cells gained is the number of exact ARBITER matches minus exact Direct prompting matches.',CI_NOTE),
    'disagreement-direction'='Severity is ordered Low, Some concerns, High. Missing ratings are counted separately.',
    'same-result-published-agreement'=paste('The 76 trials include inferred matches and ratings covering several outcomes. Overall uses available published Overall ratings. Exact-agreement differences are percentage points.',CI_NOTE),
    'signalling-agreement'='Arm values use source-specific eligible components; paired differences use components evaluable in both arms and need not equal the difference between arm percentages. Differences are percentage points. Five-level coding keeps all answers separate; collapsed coding merges yes/probably yes and no/probably no, retaining no information. Pooled includes all five domains.')
  if(e$source %in% c('published-agreement','expert-agreement','signalling-agreement')) return(paste(specific,CI_NOTE))
  if(is.null(specific)) '' else specific
}
build_supplement <- function(inputs) {
  entries <- supplement_entries(inputs)
  SUPPLEMENT_HTML$tables <- list()
  doc <- manuscript_doc() |> manuscript_par('ARBITER supplementary tables and materials',style='heading 1') |>
    manuscript_par('CONTENTS AND STABLE DISPLAY LOCATORS',style='heading 2')
  # Render in template slot order before the Word layout step moves complete families.
  html_tables <- vector('list',length(entries))
  for(i in seq_along(entries)) {
    e <- entries[[i]]
    SUPPLEMENT_HTML$tables <- list()
    if(e$source=='repeatability') {
      doc <- add_repeatability_tables(doc,e)
    } else if(is.null(e$data)) {
      doc <- add_requested_posthoc_tables(doc,e)
    } else {
      doc <- officer::body_add_break(doc) |> manuscript_par(supplement_heading(e),style='heading 2')
      rows <- if(e$source=='benchmark-set') 9L else if(e$source=='category-disagreements' || ncol(e$data)>6L) 12L else 18L
      doc <- add_paginated_table(doc,e$data,e$title,supplement_note(e),rows)
    }
    html_tables[[i]] <- SUPPLEMENT_HTML$tables
  }
  doc <- officer::body_add_break(doc) |> manuscript_par('PROMPT TEMPLATES',style='heading 2')
  prompts <- read_display('prompt-template-example')
  for(i in seq_len(nrow(prompts))) {
    doc <- manuscript_par(doc,toupper(reader_label(prompts$type[i])),style='heading 2') |>
      manuscript_par(prompts$prompt[i])
  }
  unlink('output/tables/display-supplement-tripod-llm-reporting-map.csv')
  save_manuscript_doc(doc,'output/manuscript/Supplement.docx')
  writeLines(paste(unlist(html_tables[SUPPLEMENT_ORDER],use.names=FALSE),collapse='\n<!--GT_TABLE_BOUNDARY-->\n'),'output/manuscript/qa/supplement-gt.html')
  build_reporting_map()
  invisible(entries)
}
build_reporting_map <- function() {
  SUPPLEMENT_HTML$tables <- list()
  checklist <- reporting_checklist()
  readr::write_csv(checklist,'output/tables/reporting-checklist.csv',na='')
  readr::write_csv(checklist,'output/tables/reporting-checklist-skeleton.csv',na='')
  doc <- manuscript_doc() |>
    manuscript_par('TRIPOD-LLM reporting checklist',style='heading 1') |>
    manuscript_par('ARBITER: agentic language-model risk-of-bias assessment of randomized trials compared with direct prompting') |>
    manuscript_par('The study is an LLM evaluation with risk-of-bias classification, evidence retrieval and generated justifications. Locations use manuscript section headings and numbered displays because pagination is not fixed. Item labels are abbreviated from the 2025 checklist.') |>
    manuscript_par('Reported identifies information at the cited location. Partial identifies an unreported component. Not reported means no statement was found. Not applicable is explained for each item.')
  doc <- officer::body_add_fpar(doc,officer::fpar(officer::hyperlink_ftext(
    text='Official TRIPOD-LLM checklist (Gallifant et al., Nature Medicine, 2025)',
    href='https://www.tripod-statement.org/wp-content/uploads/2025/01/TRIPOD-LLM-Checklist.pdf')))
  for(guideline in c('TRIPOD-LLM','GRRAS')) {
    if(guideline=='GRRAS') doc <- officer::body_add_break(doc) |>
      manuscript_par('GRRAS reporting checklist',style='heading 1')
    x <- checklist |> filter(.data$guideline==.env$guideline) |>
      transmute(Item=item,`Reporting item`=topic,Location=section,
        `Reporting note`=paste0(status,'. ',applicability_and_notes))
    note <- if(guideline=='TRIPOD-LLM') 'API, application programming interface; EHR, electronic health record; LLM, large language model; RoB 2, Cochrane risk-of-bias tool. Numbering follows the official 2025 TRIPOD-LLM checklist; item labels are abbreviated.' else 'GRRAS, Guidelines for Reporting Reliability and Agreement Studies. Locations refer to the same manuscript and supplement.'
    doc <- add_paginated_table(doc,x,paste(guideline,'checklist'),note,10L)
  }
  save_manuscript_doc(doc,'output/manuscript/TRIPOD-LLM.docx')
  writeLines(paste(SUPPLEMENT_HTML$tables,collapse='\n<!--GT_TABLE_BOUNDARY-->\n'),'output/manuscript/qa/reporting-gt.html')
}
