Assessing Medical Treatments (R) — Kidney Stone Example

This repository contains an R project that demonstrates Simpson’s
Paradox using a kidney-stone treatment example. It includes simulated
data, R scripts to run the analysis, an RMarkdown report, and example
plot outputs.

Contents

-   data/simulated_kidney_stones.csv — simulated dataset (600 patients)
-   R/analysis.R — main R script that runs the analysis and saves plots
    to /figs
-   R/plot_functions.R — helper plotting functions used by the analysis
    script
-   report.Rmd — R Markdown report you can render to HTML/PDF
-   figs/ — directory where plots will be saved when you run the script

Requirements

-   R >= 4.0
-   Recommended R packages: tidyverse, broom, janitor, here, rmarkdown

Install packages in R if you need:

    install.packages(c("tidyverse","broom","janitor","here","rmarkdown"))

How to run

From the project root in R (or RStudio):

    # run the analysis script (creates figs/ and console output)
    source("R/analysis.R")

    # or render the RMarkdown report to HTML
    rmarkdown::render("report.Rmd", output_file = "report.html")

Project goal (short)

Analyze treatment effectiveness while adjusting for confounding (stone
size), demonstrate Simpson’s paradox, and produce subgroup-specific
recommendations using logistic regression.
