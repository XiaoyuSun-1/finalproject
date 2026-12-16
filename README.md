# finalproject

BST 260 final project by Xiaoyu Sun, Fall 2026.

## Missing outcomes in public health surveillance and surveys

This project asks who is represented when a public health outcome is missing.
It examines two course datasets:

- **CDC waterborne outbreak reports.** Compare how often hospitalization status
  is recorded for drinking water, treated recreational water, and untreated
  recreational water outbreaks reported from 2009 through 2023.
- **NHANES 2009–2012.** Compare the survey-weighted percentage of adults with
  missing systolic blood pressure readings across age groups and examine how
  reweighting the available readings changes the estimated mean blood pressure.

### How often did outbreak reports include hospitalization status?

Among U.S. outbreaks reported from 2009 to 2023, hospitalization status was known for at least one person in 84.1% of untreated recreational water outbreaks and 92.5% of drinking water outbreaks. These percentages describe reporting completeness. A report can count even when nobody was hospitalized.

![Reports with hospitalization information by exposure. Drinking water 405 of 438, treated recreational water 511 of 560, untreated recreational water 148 of 176.](man/figures/reporting.png)

This comparison includes only outbreaks assigned to one of the three exposure groups. Percentages are unadjusted for year. [CDC data and field definitions](https://data.cdc.gov/Foodborne-Waterborne-and-Related-Diseases/NORS/5xkq-dg7x/about_data)

The [proposal](https://xiaoyusun-1.github.io/finalproject/articles/proposal.html)
describes the data sources and planned analyses. Results will appear in two
analysis vignettes on the [project site](https://xiaoyusun-1.github.io/finalproject/).
