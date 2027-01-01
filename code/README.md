# Running the weekly analyses

1. Open Group_D.Rproj from the repository root.
2. Place the original module files ashford_matches.csv and league_players.csv in code/. Keep them within the authorised group.
3. Install MASS and nnet if needed. Run `source("code/run_weekly.R")` in the RStudio console.
4. Check the dated folder under outputs/weekly/. Each script runs in a fresh session with a text log and, where applicable, a PDF. A zero in status.csv means the process finished. Check warnings separately.

The runner uses the original filenames. Week 2 Analysis contains the substantive work. The similarly named week 2.R is an empty historical file. Week 4 and 5Analysis covers the initial logistic model, and Week 5 Analysis.R contains the grouped analysis.

The eight historical analyses were tested with R 4.4.2 on 1 January 2027. Week 8 produced chi-squared approximation warnings for sparse tables. This run covers the historical scripts only. The report models and mixed-effect checks are separate.
