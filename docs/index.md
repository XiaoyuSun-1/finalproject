# finalproject

BST 260 final project by Xiaoyu Sun, Fall 2026.

## Missing outcomes in public health surveillance and surveys

In an outbreak report, zero hospitalizations and missing hospitalization
information have different meanings. In a health survey, leaving out
participants without a blood pressure reading can change the estimated
mean. I studied how often information was missing in each dataset and
how much the results changed after adjustment.

### Hospitalization reporting in waterborne outbreaks

Among U.S. outbreaks reported to CDC from 2009 through 2023, 148 of 176
outbreaks linked to untreated recreational water (84.09091%) had
hospitalization information for at least one person. The corresponding
figure for drinking water was 405 of 438 (92.46575%). The difference
persisted after adjustment for year.

![Percentage of outbreak reports with hospitalization information.
Drinking water 92.46575%, treated recreational water 91.25%, untreated
recreational water 84.09091%.](reference/figures/reporting.png)

Percentage of outbreak reports with hospitalization information.
Drinking water 92.46575%, treated recreational water 91.25%, untreated
recreational water 84.09091%.

[See the comparison by
year](https://xiaoyusun-1.github.io/finalproject/articles/waterborne.html)
or check the [CDC field
definitions](https://data.cdc.gov/Foodborne-Waterborne-and-Related-Diseases/NORS/5xkq-dg7x/about_data).

### Missing blood pressure readings in NHANES

In the 2009–2012 NHANES sample, younger adults were more likely to be
missing a systolic blood pressure reading. The weighted percentage was
5.217116% at ages 20–39 and 3.224602% at ages 60 and older. Reweighting
the available readings by age group, sex and survey cycle reduced the
estimated mean by 0.07493385 mm Hg.

[See the blood pressure
analysis](https://xiaoyusun-1.github.io/finalproject/articles/blood-pressure.html)
or read about the [NHANES survey
weights](https://wwwn.cdc.gov/nchs/nhanes/tutorials/weighting.aspx).

### Project materials

The [original
proposal](https://xiaoyusun-1.github.io/finalproject/articles/proposal.html)
describes the questions I started with. The
[repository](https://github.com/XiaoyuSun-1/finalproject) contains the R
functions and Quarto articles. To rebuild the site, install the package
dependencies listed in DESCRIPTION, including Suggested packages, and
Quarto. From the project folder, run the following in R.

``` r

install.packages(".", repos = NULL, type = "source")
source("inst/scripts/reporting-chart.R")
pkgdown::build_site(install = FALSE, preview = FALSE)
```

### AI use

I used ChatGPT to refine the wording of the report and debug the R code.
