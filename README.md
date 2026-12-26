# Statistical Analysis in R

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/RStudio-75AADB?style=for-the-badge&logo=rstudioide&logoColor=white)
![Statistics](https://img.shields.io/badge/Topic-Probability%20%26%20Statistics-4B8BBE?style=for-the-badge)
![Year](https://img.shields.io/badge/Year-2021-lightgrey?style=for-the-badge)

Nine short R scripts that work through the core of an applied probability and statistics course, from basic syntax to sampling distributions and linear regression. They use base R only, so there are no packages to install.

> Originally written between July and November 2021 as undergraduate coursework. In 2026 the scripts were reorganised into one topic per file, and a few formula and path mistakes were corrected.

## Features

- One topic per script, from basic syntax to linear regression
- Custom functions for the mode, outliers and grouped frequencies
- Bar, pie, box and scatter plots, plus histograms

## Scripts

| # | Script | Topics |
|---|---|---|
| 01 | [R basics](scripts/01_r_basics.R) | Arithmetic, comparisons, assignment, vectors |
| 02 | [Control flow and functions](scripts/02_control_flow_and_functions.R) | Conditions, loops, file import/export, quadratic roots, compound interest |
| 03 | [Scope, sequences and sampling](scripts/03_scope_sequences_and_sampling.R) | Variable scope, `seq`, `sample`, weighted probabilities |
| 04 | [Frequency tables and charts](scripts/04_frequency_tables_and_charts.R) | Factors, one-way and two-way tables, bar, pie and box plots |
| 05 | [Descriptive statistics](scripts/05_descriptive_statistics.R) | Mean, median, quartiles, custom mode and outlier functions |
| 06 | [Frequency distributions](scripts/06_frequency_distributions.R) | Grouped data, frequency polygon, cumulative frequency |
| 07 | [Forest fires exploration](scripts/07_forest_fires_exploration.R) | Exploratory analysis of a real data set |
| 08 | [Sampling distributions](scripts/08_sampling_distributions.R) | Repeated sampling, behaviour of the sample mean |
| 09 | [Correlation and regression](scripts/09_correlation_and_regression.R) | Pearson correlation, `lm`, ANOVA |

## Sample output

![Four plots: a grouped bar chart, a box plot with outliers, a histogram with a frequency polygon and a scatter plot with a regression line](docs/images/plots.png)

Drawn by scripts 04, 05, 06 and 09.

## Tech stack

R (base packages only) · RStudio (optional)

## Getting started

You need [R](https://cran.r-project.org/). RStudio is optional.

Run every script **from the repository root**, because the data paths are relative:

```bash
git clone https://github.com/PulasthiTharaka/Statistical-Analysis-R.git
cd Statistical-Analysis-R
Rscript scripts/05_descriptive_statistics.R
```

With `Rscript`, plots are saved to `Rplots.pdf`. In RStudio, set the working directory to the repository root and run the script line by line to see each plot.

## Data

| File | Contents |
|---|---|
| `people.txt` | Three-row import example |
| `accommodation.csv` | Coded survey: age, gender, accommodation type |
| `baseball_teams.txt` | Attendance, salary and stadium years for 30 baseball teams, 1998 |
| `shareholders.txt` | Number of shareholders for a group of companies |
| `forest_fires.txt` | Forest Fires data set |
| `nicotine.txt` | Nicotine measurements |
| `drying_period.txt` | Drying period and solids removed |

The Forest Fires data comes from P. Cortez and A. Morais (2007), via the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/162/forest+fires). The other files are small teaching data sets supplied with the course.

## Author

**Pulasthi Gunasekara** · [GitHub](https://github.com/PulasthiTharaka)
