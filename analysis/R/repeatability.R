repeat_run_inventory <- function() {
  tidyr::expand_grid(arm=names(ARMS),run=c('Original','Repeat 1','Repeat 2')) |>
    mutate(folder=if_else(run=='Original',unname(ARMS[arm]),paste0(
      if_else(arm=='ARBITER-Sonnet','rob2-kit-benchmark','nokit-baseline'),
      '-sonnet-5.5-medium-repeat',substr(run,8,8),'-2026-11-17')))
}

repeat_inputs <- function(entry) {
  kit <- entry$arm=='ARBITER-Sonnet'
  prefix <- if(kit) 'rob2kit' else 'model'
  path <- file.path('..',entry$folder,'results-102')
  ratings <- read_input(file.path(path,paste0(prefix,'-domain-labels.csv')))
  labels <- bind_rows(lapply(paste0('D',1:5),function(d) ratings |>
    transmute(slug,domain=d,arm=entry$arm,label=clean_label(.data[[paste0(prefix,'_',d)]]))))
  signals <- read_input(file.path(path,paste0(prefix,'-signalling-answers.csv')))
  if(kit) signals <- left_join(signals,question_map(),by='question_id') else signals$question <- signals$question_id
  list(labels=labels,signals=mutate(signals,arm=entry$arm,active=active=='yes'))
}

repeatability <- function(inputs,checks,weights) {
  inventory <- repeat_run_inventory()
  runs <- lapply(seq_len(nrow(inventory)),function(i) {
    entry <- inventory[i,]
    x <- if(entry$run=='Original') inputs else repeat_inputs(entry)
    labels <- filter(x$labels,arm==entry$arm,domain!='Overall')
    rules <- if(entry$run=='Original') filter(checks,arm==entry$arm) else domain_checks(x)
    stopifnot(nrow(labels)==510L,!anyDuplicated(paste(labels$slug,labels$domain)),
      setequal(labels$slug,inputs$trials$slug),nrow(rules)==510L)
    list(labels=mutate(labels,run=entry$run),rules=mutate(rules,run=entry$run))
  })
  labels <- bind_rows(lapply(runs,`[[`,'labels'))
  rules <- bind_rows(lapply(runs,`[[`,'rules'))
  overrides <- readr::read_csv('data-derived/repeat-overrides.csv',show_col_types=FALSE)
  departures <- filter(rules,arm=='ARBITER-Sonnet',status=='Reported departure') |>
    left_join(overrides,by=c('run','slug','domain'),relationship='one-to-one')
  stopifnot(nrow(departures)==nrow(overrides),all(departures$recorded))
  rule_counts <- rules |> count(arm,run,status) |> group_by(arm,run) |>
    complete(status=c('Consistent','Violation','Invalid answer path','Not evaluable','Reported departure'),
      fill=list(n=0L)) |> ungroup() |>
    mutate(status=recode(status,'Violation'='Algorithm violation',
      'Reported departure'='Recorded override'))
  ratings <- labels |> mutate(label=coalesce(label,'Missing')) |> count(arm,run,label) |>
    group_by(arm,run) |> complete(label=c(LABELS,'Missing'),fill=list(n=0L)) |>
    mutate(share=n/sum(n)) |> ungroup()
  references <- revision_references(inputs) |> select(slug,domain,reference,rating)
  comparison <- inner_join(references,labels,by=c('slug','domain'),relationship='many-to-many') |>
    mutate(exact=!is.na(label) & label==rating)
  agreement <- contrasts <- list()
  for(ref in unique(comparison$reference)) {
    groups <- lapply(seq_len(nrow(inventory)),function(i) {
      d <- filter(comparison,reference==ref,arm==inventory$arm[i],run==inventory$run[i])
      list(reps=share_estimate(d,d$exact,weights),count=sum(d$exact),n=nrow(d))
    })
    agreement[[ref]] <- bind_rows(lapply(seq_along(groups),function(i)
      interval_table(groups[[i]]$reps) |> mutate(arm=inventory$arm[i],run=inventory$run[i],
        reference=ref,count=groups[[i]]$count,n=groups[[i]]$n)))
    contrasts[[ref]] <- bind_rows(lapply(1:3,function(i) bind_rows(lapply(4:6,function(j)
      interval_table(groups[[i]]$reps-groups[[j]]$reps) |>
        mutate(reference=ref,ARBITER=inventory$run[i],`Direct prompting`=inventory$run[j],
          n=groups[[i]]$n)))))
  }
  within <- bind_rows(lapply(names(ARMS),function(a) {
    wide <- labels |> filter(arm==a) |> select(slug,domain,run,label) |>
      pivot_wider(names_from=run,values_from=label)
    bind_rows(lapply(c('D1-D5',paste0('D',1:5)),function(g) {
      d <- if(g=='D1-D5') wide else filter(wide,domain==g)
      m <- as.matrix(select(d,Original,`Repeat 1`,`Repeat 2`))
      events <- list('Original and Repeat 1'=m[,1]==m[,2],
        'Original and Repeat 2'=m[,1]==m[,3],'Repeat 1 and Repeat 2'=m[,2]==m[,3],
        'All three equal'=m[,1]==m[,2] & m[,1]==m[,3])
      proportions <- bind_rows(lapply(names(events),function(event_name) {
        e <- !is.na(events[[event_name]]) & events[[event_name]]
        interval_table(share_estimate(d,e,weights)) |> mutate(metric=event_name,n=nrow(d),count=sum(e))
      }))
      w <- bootstrap_rows(d,weights)
      patterns <- apply(m,1,paste,collapse='|')
      distinct <- !duplicated(patterns)
      pattern_counts <- rowsum(w,factor(patterns,levels=patterns[distinct]),reorder=FALSE)
      # Sum sufficient statistics for complete rating patterns in every replicate.
      m <- m[distinct,,drop=FALSE]
      valid <- complete.cases(m)
      counts <- vapply(LABELS,function(label) rowSums(m[valid,,drop=FALSE]==label),numeric(sum(valid)))
      pw <- pattern_counts[valid,,drop=FALSE]
      n <- colSums(pw)
      p <- crossprod(counts,pw)/rep(3*n,each=length(LABELS))
      pe <- colSums(p^2)
      po <- as.numeric(crossprod(rowSums(counts*(counts-1))/6,pw))/n
      kappa <- interval_table(rbind(`Fleiss kappa`=(po-pe)/(1-pe))) |> mutate(n=n[1],count=NA_integer_)
      bind_rows(proportions,kappa) |> mutate(arm=a,domain=g)
    }))
  }))
  original_cost <- readr::read_csv('data-derived/api-cost-trials.csv',show_col_types=FALSE) |>
    select(arm,slug,original_cost=point)
  resources <- readr::read_csv('data-derived/harness-resources.csv',show_col_types=FALSE) |>
    left_join(original_cost,by=c('arm','slug')) |>
    transmute(arm,run,slug,`Runtime (minutes)`=harness_seconds/60,
      `API list-price equivalent (USD)`=coalesce(cost_usd,original_cost)) |>
    pivot_longer(c(`Runtime (minutes)`,`API list-price equivalent (USD)`),names_to='measure')
  stopifnot(!anyNA(resources$value))
  resources <- resources |> group_by(arm,run,measure) |>
    summarise(n=n(),mean=mean(value),sd=sd(value),median=median(value),
      q1=quantile(value,.25,type=7),q3=quantile(value,.75,type=7),.groups='drop')
  list('repeat-reference-agreement'=bind_rows(agreement),'repeat-paired-differences'=bind_rows(contrasts),
    'repeat-within-arm-agreement'=within,'repeat-rule-checks'=rule_counts,
    'repeat-recorded-overrides'=select(departures,arm,run,slug,domain,algorithm,label,recorded),
    'repeat-rating-distributions'=ratings,'repeat-resources'=resources)
}
