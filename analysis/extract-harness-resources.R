# Run from analysis/ with local raw logs available.
source('R/load.R')
source('R/extract-run-metrics.R')
source('R/api-cost.R')
source('R/algorithms.R')
source('R/repeatability.R')
source('R/trial-selection.R')

inputs <- load_inputs()
trials <- inputs$trials
inventory <- repeat_run_inventory()
resources <- bind_rows(lapply(seq_len(nrow(inventory)),function(i) {
  entry <- inventory[i,]
  message(entry$arm,' / ',entry$run)
  bind_rows(lapply(trials$slug,function(slug) {
    folder <- file.path('..',entry$folder,'logs',slug)
    meta <- json_object(file.path(folder,'meta.json'))
    duration <- cost <- numeric()
    for(turn in meta$turns) {
      terminal <- read_terminal_result(file.path(folder,paste0('turn',turn$n,'.jsonl')))
      if(is.null(terminal)) {
        if(!is.null(turn$usage)) stop('Missing terminal result: ',folder,' turn ',turn$n)
        next
      }
      duration <- c(duration,numeric_field(terminal$duration_ms))
      if(entry$run!='Original') cost <- c(cost,sonnet_terminal_cost(terminal))
    }
    stopifnot(length(duration)>0L,!anyNA(duration))
    tibble(arm=entry$arm,run=entry$run,slug,harness_seconds=sum(duration)/1000,
      cost_usd=if(entry$run=='Original') NA_real_ else complete_sum(cost))
  }))
}))
readr::write_csv(resources,'data-derived/harness-resources.csv',na='')
repeat_arbiter <- filter(inventory,arm=='ARBITER-Sonnet',run!='Original')
overrides <- bind_rows(lapply(seq_len(nrow(repeat_arbiter)),function(i) {
  entry <- repeat_arbiter[i,]
  bind_rows(lapply(trials$slug,function(slug) {
    path <- file.path('..',entry$folder,'bundles',paste0(slug,'.rob2.zip'))
    stopifnot(file.exists(path))
    canonical <- json_zip(path,'canonical.json')
    bind_rows(lapply(seq_along(canonical$domain_records),function(k) {
      d <- canonical$domain_records[[k]]
      domain <- match(d$domain_id,paste0('domain:',c('randomization','deviations','missing','measurement','selection')))
      stopifnot(!is.na(domain))
      tibble(run=entry$run,slug=slug,domain=paste0('D',domain),
        override=d$decision$proposed!=d$decision$adopted,recorded=!is.null(d$decision$adjudication))
    }))
  }))
}))
readr::write_csv(filter(overrides,override) |> select(-override),'data-derived/repeat-overrides.csv')
audit_trial_prompts(inputs)
