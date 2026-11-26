load_trial_selection <- function(inputs) {
  workbook <- 'data-curated/trial-selection.xlsx'
  x <- readxl::read_xlsx(workbook,sheet='Trials (102)',col_types='text')
  exclusions <- readxl::read_xlsx(workbook,sheet='Not in the 102',col_types='text')
  stopifnot(nrow(readxl::read_xlsx(workbook,sheet='Notes',col_names='note'))==5L,
    nrow(x)==102L,!anyDuplicated(x[['Trial ID']]),setequal(x[['Trial ID']],inputs$trials$slug),
    setequal(x[['Trial ID']],inputs$targets$slug))
  t <- inputs$targets[match(x[['Trial ID']],inputs$targets$slug),]
  s <- inputs$trials[match(x[['Trial ID']],inputs$trials$slug),]
  normalize <- function(v) trimws(coalesce(v,''))
  crosscheck <- c('NCT'='nct','Assessed result'='assess_outcome',
    'Assessed time point'='assess_time_point','Assessed result as printed'='assess_values_as_printed',
    'Label comparison'='label_contrast','Same result as the published label?'='assess_vs_label',
    "Assessed result is the trial's primary or the review's outcome"='assess')
  for(k in names(crosscheck)) stopifnot(identical(normalize(x[[k]]),normalize(t[[crosscheck[[k]]]])))
  stopifnot(identical(s$meta_id,t$meta_id),identical(s$assess_vs_label,t$assess_vs_label),
    identical(normalize(s$nct),normalize(t$nct)))
  result <- x |>
    transmute(`Review ID`=t$meta_id,Review,Trial,`Trial ID`,NCT,`Review field`,`Review DOI`,
      `Position in review RoB table`=`Position in the review's risk-of-bias table`,`How selected`,
      Outcome=`Assessed result`,Comparison=t$label_contrast,`Time point`=`Assessed time point`,
      `Numerical result as printed`=`Assessed result as printed`,
      `Source of assessed result`=if_else(t$assess=='meta outcome','Review outcome','Trial primary'),
      `Same result as published label`=sub(' [(].*','',t$assess_vs_label),
      `Inferred`=if_else(grepl('[(]inferred[)]',t$assess_vs_label),'Yes','No'),
      `Published rating covers several outcomes`=if_else(grepl('several outcomes',t$assess_vs_label),'Yes','No'),
      `Assessed result moved from trial primary to rated result`=if_else(t$assess=='meta outcome','Yes','No'))
  corrections <- list()
  fix <- function(rows,column,replacement) {
    changes <- tibble(slug=result[['Trial ID']][rows],field=column,old=result[[column]][rows],new=replacement) |>
      filter(coalesce(old,'')!=coalesce(new,''))
    corrections[[length(corrections)+1L]] <<- changes
    result[[column]][rows] <<- replacement
  }
  fix(t$slug=='kang25-recovery-2020','Trial','Kang 2020 RECOVERY')
  jama <- t$meta_id=='jama-sglt2'
  fix(jama,'Review',sub('^:', 'JAMA:',result$Review[jama]))
  fix(jama,'Review field','General medicine')
  fix(jama,'Review DOI','10.1001/jama.2025.20834')
  # Use the trial groups in the structured outcome and numerical anchor when
  # the workbook's label-comparison field describes a different review contrast.
  assessed_comparisons <- c(
    'an-2021'='Preoperative telerehabilitation, patient education, and usual care (time-by-group test)',
    'aarnoutse-2017'='Rifampin 600 mg, 900 mg, and 1,200 mg, reported separately',
    'boeree-2017'='Control and four experimental regimens, reported separately',
    'dian-2018'='Rifampin 450 mg, 900 mg, and 1,350 mg, reported separately',
    'testing'='Methylprednisolone vs placebo, all visits',
    'barratt-2024'='Cemdisiran vs placebo',
    'caprie'='Clopidogrel 75 mg vs aspirin 325 mg, full trial population',
    'stopdapt-2'='1-month DAPT followed by clopidogrel vs 12-month DAPT, as reported in the 1-year trial',
    'stopdapt-3'='Clopidogrel vs aspirin from 30 days to 1 year',
    'monarch-plus'='Abemaciclib plus NSAI vs placebo plus NSAI, cohort A',
    'freeman-2020'='CBD 400 mg and CBD 800 mg, each vs placebo (three groups at week 16)')
  for(slug in names(assessed_comparisons)) fix(t$slug==slug,'Comparison',assessed_comparisons[[slug]])
  aligned <- t$slug[startsWith(t$assess_vs_label,'same')]
  stopifnot(length(aligned)==76L)
  list(trials=result,exclusions=exclusions,corrections=bind_rows(corrections),aligned=aligned)
}

audit_trial_prompts <- function(inputs,root='..') {
  targets <- inputs$targets
  audit <- bind_rows(lapply(names(ARMS),function(arm) {
    bind_rows(lapply(seq_len(nrow(targets)),function(i) {
      x <- targets[i,]
      metadata <- json_object(file.path(root,ARMS[[arm]],'logs',x$slug,'meta.json'))
      prompt <- sub('^/rob2-assess ', '',metadata$prompt)
      prompt <- strsplit(prompt,'\n\n',fixed=TRUE)[[1]][1]
      expected <- paste0('Assess risk of bias for ',x$assess_outcome,' defined as ',
        x$assess_values_as_printed,' in ',x$slug,'.')
      tibble(arm=arm,slug=x$slug,exact_match=identical(prompt,expected),
        observed=if(!identical(prompt,expected)) prompt else NA_character_,
        expected=if(!identical(prompt,expected)) expected else NA_character_)
    }))
  }))
  readr::write_csv(audit,'data-derived/trial-prompt-audit.csv',na='')
}
