revision_references <- function(inputs) {
  adjudication_cells(inputs) |>
    select(slug,domain,kit,nokit,`Human Review 1`=independent_1,
      `Human Review 2`=independent_2,`Published label`=meta) |>
    pivot_longer(c(`Human Review 1`,`Human Review 2`,`Published label`),
      names_to='reference',values_to='rating')
}

paired_binary_summary <- function(d,weights,eligible,arbiter,direct) {
  arbiter <- !is.na(arbiter) & arbiter
  direct <- !is.na(direct) & direct
  a <- share_estimate(d,arbiter,weights,eligible)
  b <- share_estimate(d,direct,weights,eligible)
  interval_table(rbind(ARBITER=a[1,],`Direct prompting`=b[1,],
    `ARBITER minus Direct prompting`=(a-b)[1,])) |>
    rename(source=metric) |>
    mutate(n=sum(eligible),count=c(sum(eligible & arbiter),sum(eligible & direct),NA_integer_),
      net_cells=c(NA_integer_,NA_integer_,sum(eligible & arbiter)-sum(eligible & direct)))
}

revision_agreement <- function(inputs,weights,aligned) {
  references <- revision_references(inputs)
  binary <- stratified <- direction <- list()
  for(ref in unique(references$reference)) {
    d <- filter(references,reference==ref)
    r <- match(d$rating,LABELS)
    a <- match(d$kit,LABELS)
    b <- match(d$nokit,LABELS)
    for(k in 2:3) for(sensitivity in c(TRUE,FALSE)) {
      measure <- if(sensitivity) 'Sensitivity' else 'Specificity'
      binary[[length(binary)+1L]] <- paired_binary_summary(d,weights,
        !is.na(r) & ((r>=k)==sensitivity),(a>=k)==sensitivity,(b>=k)==sensitivity) |>
        mutate(reference=ref,positive_class=c('Some concerns or High','High')[k-1L],measure=measure)
    }
    for(low in c(TRUE,FALSE)) {
      stratum <- if(low) 'Low' else 'Some concerns or High'
      stratified[[length(stratified)+1L]] <- paired_binary_summary(d,weights,
        !is.na(r) & ((r==1)==low),a==r,b==r) |> mutate(reference=ref,stratum=stratum)
    }
    direction[[ref]] <- bind_rows(lapply(list(ARBITER=a,`Direct prompting`=b),function(x)
      tibble(less_severe=sum(x<r,na.rm=TRUE),more_severe=sum(x>r,na.rm=TRUE),
        equal=sum(x==r,na.rm=TRUE),missing=sum(is.na(x)|is.na(r)),n=length(r))),.id='source') |>
      mutate(reference=ref)
  }
  restricted_weights <- stratified_cluster_weights(filter(inputs$trials,slug %in% aligned),
    ncol(weights),20261018L)
  restricted <- bind_rows(lapply(c('D1-D5',paste0('D',1:5),'Overall'),function(g) {
    d <- inputs$labels |> filter(slug %in% aligned,!is.na(meta),
      if(g=='D1-D5') domain!='Overall' else domain==g)
    a <- filter(d,arm=='ARBITER-Sonnet')
    b <- filter(d,arm=='Baseline-Sonnet')
    stopifnot(identical(paste(a$slug,a$domain),paste(b$slug,b$domain)),identical(a$meta,b$meta))
    ar <- agreement_replicates(a,restricted_weights)[c('accuracy','kappa'),,drop=FALSE]
    br <- agreement_replicates(b,restricted_weights)[c('accuracy','kappa'),,drop=FALSE]
    bind_rows(interval_table(ar) |> mutate(source='ARBITER',count=c(sum(a$label==a$meta,na.rm=TRUE),NA_integer_)),
      interval_table(br) |> mutate(source='Direct prompting',count=c(sum(b$label==b$meta,na.rm=TRUE),NA_integer_)),
      interval_table(ar-br) |> mutate(source='ARBITER minus Direct prompting',count=NA_integer_)) |>
      mutate(domain=g,n=nrow(a))
  }))
  list('binary-classification'=bind_rows(binary),'severity-stratified-agreement'=bind_rows(stratified),
    'disagreement-direction'=bind_rows(direction),'same-result-published-agreement'=restricted)
}
