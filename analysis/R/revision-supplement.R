read_revision_table <- function(name) {
  readr::read_csv(file.path('output/tables',paste0(name,'.csv')),show_col_types=FALSE)
}

qualify_trial_selection_locators <- function(x) {
  # LABEL-TARGETS.csv records assess_source for trial report and appendix
  # locators. The comparison locators for these two reviews use their supplements.
  qualify_trial_locator <- function(value) {
    sub_prefix <- "(?i)\\b(?:paper |(appendix |supplementary ))?((?:table|figure) +[A-Z]?[0-9]+[A-Z]?\\b)"
    gsub(sub_prefix, "Trial report, \\1\\2", value, perl=TRUE)
  }
  qualify_review_locator <- function(value, trial) {
    case_when(
      trial %in% c('canvas-program','empa-reg-outcome') ~
        gsub('eTable ', 'Neuen et al., eTable ', value, fixed=TRUE),
      trial == 'attal-2021' ~
        sub('Table 1 or Figure 9A', 'Soliman et al., Table 1 or Soliman et al., Figure 9A', value, fixed=TRUE),
      .default=value)
  }
  x |> mutate(
    across(c(Outcome,`Time point`,`Numerical result as printed`), qualify_trial_locator),
    across(c(`Comparison in the published label`,`Assessed comparison`),
      ~qualify_review_locator(.x,`Trial ID`)))
}

trial_selection_display <- function() {
  x <- readr::read_csv('output/tables/trial-selection.csv',col_types=readr::cols(.default='c'),
    trim_ws=FALSE,na='') |> qualify_trial_selection_locators()
  paste_fields <- function(...) apply(cbind(...),1,function(r) paste(r[!is.na(r) & nzchar(r)],collapse=' | '))
  x |> transmute(
    Trial=paste_fields(Trial,`Trial ID`,NCT),
    Review=paste_fields(`Review ID`,Review,`Review field`,`Review DOI`),
    Selection=paste_fields(paste('Position',`Position in review RoB table`),`How selected`),
    `Assessed result`=paste_fields(Outcome,`Assessed comparison`,`Time point`,`Numerical result as printed`),
    `Comparison in the published label`=coalesce(`Comparison in the published label`,''),
    `Assessed comparison`=coalesce(`Assessed comparison`,''),
    `Assessed comparison differs`,
    `Source and move`=paste_fields(`Source of assessed result`,
      paste('Moved from trial primary:',`Assessed result moved from trial primary to rated result`)),
    `Match to published label`=paste_fields(`Same result as published label`,
      if_else(Inferred=='Yes','Inferred',''),
      if_else(`Published rating covers several outcomes`=='Yes','Rating covers several outcomes','')))
}

revision_difference <- function(x) paste0(sprintf('%+.1f',100*x$estimate),' ',
  fmt_ci(100*x$lower,100*x$upper,1))

revision_pair_display <- function(file,keys) {
  x <- read_revision_table(file)
  x$value <- if_else(is.na(x$count),revision_difference(x),fmt_estimate(x,TRUE))
  result <- x |> select(all_of(keys),source,value) |> pivot_wider(names_from=source,values_from=value) |>
    rename(`Difference, percentage points (95% CI)`=`ARBITER minus Direct prompting`)
  if(file=='severity-stratified-agreement') result <- left_join(result,
    filter(x,!is.na(net_cells)) |> select(all_of(keys),`Net cells gained`=net_cells),by=keys)
  clean_display(result)
}

same_result_display <- function() {
  x <- read_revision_table('same-result-published-agreement')
  x$value <- if_else(x$metric=='kappa',fmt_estimate(x),
    if_else(is.na(x$count),revision_difference(x),fmt_estimate(x,TRUE)))
  x |> select(domain,source,n,metric,value) |> pivot_wider(names_from=metric,values_from=value) |>
    rename(Domain=domain,Source=source,N=n,`Exact agreement or difference (95% CI)`=accuracy,
      `Weighted Cohen kappa or difference (95% CI)`=kappa)
}

add_repeatability_tables <- function(doc,e) {
  number <- paste0('eTable ',e$number)
  doc <- officer::body_add_break(doc) |> manuscript_par(paste0(number,'. ',e$title),style='heading 2')
  add_panel <- function(doc,table,title,note='') {
    doc <- manuscript_par(doc,title,style='heading 2')
    add_paginated_table(doc,table,paste(number,title),note)
  }
  x <- read_display('repeat-reference-agreement')
  agreement <- x |> mutate(value=fmt_estimate(x,TRUE)) |>
    select(arm,run,reference,value) |> pivot_wider(names_from=reference,values_from=value)
  doc <- add_panel(doc,clean_display(agreement),'A. Exact agreement by run',CI_NOTE)
  for(ref in unique(x$reference)) {
    d <- read_revision_table('repeat-paired-differences') |> filter(reference==ref)
    matrix <- d |> mutate(value=revision_difference(d)) |> select(ARBITER,`Direct prompting`,value) |>
      pivot_wider(names_from=`Direct prompting`,values_from=value)
    doc <- add_panel(doc,matrix,paste('B. Paired run differences against',ref),
      paste('Rows are ARBITER runs and columns are Direct prompting runs. Values are percentage points.',CI_NOTE))
  }
  x <- read_display('repeat-within-arm-agreement')
  within <- x |> mutate(value=if_else(metric=='Fleiss kappa',
    paste0(fmt_number(estimate,3), ' ',fmt_ci(lower,upper,3)),fmt_estimate(x,TRUE))) |>
    select(arm,domain,metric,value) |> pivot_wider(names_from=metric,values_from=value)
  doc <- add_panel(doc,clean_display(within),'C. Within-arm agreement',
    paste('Missing ratings count as disagreement for exact agreement. Fleiss kappa uses cells with all three ratings.',CI_NOTE))
  rules <- read_display('repeat-rule-checks') |> pivot_wider(names_from=status,values_from=n)
  doc <- add_panel(doc,clean_display(rules),'D. Rule checks',
    'ARBITER Repeat 2 recorded an override in award-10-2018 D2.')
  x <- read_display('repeat-rating-distributions')
  ratings <- x |> group_by(arm,run) |> mutate(value=fmt_fraction(n,sum(n))) |> ungroup() |>
    select(arm,run,label,value) |> pivot_wider(names_from=label,values_from=value) |>
    select(arm,run,all_of(LABELS),Missing)
  doc <- add_panel(doc,clean_display(ratings),'E. Rating distributions')
  x <- read_display('repeat-resources') |>
    transmute(arm,run,measure,n,`Median (IQR)`=sprintf('%.2f (%.2f–%.2f)',median,q1,q3),
      `Mean (SD)`=sprintf('%.2f (%.2f)',mean,sd))
  add_panel(doc,clean_display(x),'F. Runtime and API list-price equivalents')
}
