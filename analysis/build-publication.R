# Rebuild publication artifacts from finalized estimates, without resampling.
# Run run.R first when statistical inputs or estimands change.
source('R/load.R')
for(f in setdiff(list.files('R',pattern='[.]R$',full.names=TRUE),'R/load.R')) source(f)
python <- Sys.getenv('ARBITER_PYTHON', unset=Sys.which('python'))
if(!nzchar(python)) python <- Sys.which('python3')
args <- commandArgs(TRUE)
if('--figure2-only' %in% args) {
  figure_python <- Sys.getenv('ARBITER_FIGURE_PYTHON',unset=python)
  source_root <- Sys.getenv('ARBITER_SOURCE_ROOT')
  if(!nzchar(source_root)) stop('Set ARBITER_SOURCE_ROOT to the ARBITER source checkout.')
  stopifnot(system2(figure_python,c('figure1/build.py','--figure2-only',
    '--logs-root','..','--arbiter-root',shQuote(source_root)))==0L)
} else {
  inputs <- load_inputs()
  build_displays(inputs,adjudication_cells(inputs),rebuild_figures=!'--tables-only' %in% args)
}
# Refresh HTML from the finalized analysis and supplement materials.
stopifnot(system2(python,c('../scripts/prepare-avatar-supplement.py'))==0L)
stopifnot(system2(python,c('../scripts/report-refresh.py'))==0L)
