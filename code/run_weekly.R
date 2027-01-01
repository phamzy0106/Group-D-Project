# From the project root run source("code/run_weekly.R").
# Uses the original script names to keep file history intact.
local({
  scripts <- c("Week 2 Analysis", "Week 3 Analysis", "Week 4 and 5Analysis",
               "Week 5 Analysis.R", "Week 6 analysis", "Week 8 Analysis",
               "Week 9 Analysis", "Code for Question 3 (minutes played)")
  data <- c("league_players.csv","ashford_matches.csv")
  required <- file.path("code", c(scripts, data))
  missing <- required[!file.exists(required)]
  if (length(missing)) stop("Missing project files: ", paste(missing,collapse=", "),
    ". Open Group_D.Rproj and place the original module CSVs in code/.")
  for (pkg in c("MASS","nnet"))
    if (!requireNamespace(pkg,quietly=TRUE)) stop("Install ",pkg," before running.")
  out <- file.path("outputs","weekly",format(Sys.time(),"%Y%m%d-%H%M%S"))
  if (!dir.create(out,recursive=TRUE)) stop("Cannot create a new output folder.")
  run <- function(script) {
    id <- sub("[.]R$","",script)
    work <- tempfile()
    dir.create(work)
    stopifnot(all(file.copy(file.path("code",data),work)))
    writeLines(c("set.seed(6134)",readLines(file.path("code",script),warn=FALSE)),
               file.path(work,"analysis.R"))
    old <- setwd(work)
    status <- tryCatch(system2(file.path(R.home("bin"),"Rscript"),
      c("--vanilla","analysis.R"),stdout="log.txt",stderr="log.txt"),
      finally=setwd(old))
    for (name in c("log.txt","Rplots.pdf")) {
      f <- file.path(work,name)
      if (file.exists(f)) stopifnot(file.copy(f,file.path(out,paste0(id,".",tools::file_ext(name)))))
    }
    message(id, if (status==0) " OK" else " FAILED")
    status
  }
  status <- vapply(scripts, run, integer(1))
  write.csv(data.frame(script=scripts,status=status),file.path(out,"status.csv"),row.names=FALSE)
  if (any(status!=0)) stop("Check failed scripts in ",out)
  message("Weekly runs complete. Review warnings and plots in ",out)
})
