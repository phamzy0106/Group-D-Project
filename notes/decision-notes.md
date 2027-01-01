# Decision notes

This retrospective account was compiled on 1 January 2027 from the [weekly scripts](../code/) and [contribution record](Group%20Contributions.pdf). The weeks refer to the work described. Reasons summarise the statistical rationale visible in the code. They do not establish who approved each choice.

| When | Decision and rationale | Evidence in code/ |
|---|---|---|
| Week 2 | Start with a linear model for minutes to explore a numerical response and inspect differences by position. | Week 2 Analysis |
| Week 3 | Classify candidate outcomes before fitting models. Minutes are numerical, injury is binary and goals are counts. | Week 3 Analysis |
| Week 4 | Use a binomial model for injury because each player has one yes/no outcome. Inspect deviance residuals. | Week 4 and 5Analysis |
| Week 5 | Compare linear through quartic training load terms to check whether the log odds change by a constant amount per level. | Week 5 Analysis.R |
| Week 6 | Fit Poisson models for goals and compare venue and opponent rank terms. Check sensitivity to the high-scoring match. | Week 6 analysis |
| Week 8 | Examine injury by position, load and previous injuries in tables. Use trend tests for ordered categories. | Week 8 Analysis |
| Week 9 | Examine the position association after allowing for load and previous injuries. Treat loss, draw and win as ordered outcomes and compare with an unordered alternative. | Week 9 Analysis |
| Week 12 | Choose venue, minutes and injury and assign a pair to each. The meeting record confirms the split but does not give a detailed rationale. | Group Contributions.pdf in notes/ |
| 1 January 2027 | Define the missing minutes proportion before plotting, load player data for standalone runs and remove a truncated line. Keep original versions in Git history. | Week 2, 4 and 8 scripts |

## Later decisions

Record the date, people involved, alternatives, reason for the choice and supporting file. Distinguish proposed changes from agreed changes. Keep detailed report decisions with the restricted working files.
