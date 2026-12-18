# Which waterborne outbreaks have hospitalization information?

## Abstract

I compared hospitalization reporting across three water exposure groups
using 1,174 U.S. outbreaks reported to CDC from 2009 through 2023.
Hospitalization status was available for at least one person in
84.09091% of outbreaks linked to untreated recreational water, 91.25% of
those linked to treated recreational water and 92.46575% of those linked
to drinking water. The difference between drinking water and untreated
recreational water was 8.374844 percentage points before adjustment for
year and 8.661577 points after adjustment.

## Data and inclusion criteria

I used the course package’s `waterborne` extract from the [CDC National
Outbreak Reporting
System](https://data.cdc.gov/Foodborne-Waterborne-and-Related-Diseases/NORS/5xkq-dg7x/about_data).
The course data are a fixed snapshot. The live database can change as
jurisdictions update their reports. Each observation is one outbreak,
regardless of how many people became ill.

I restricted the sample to outbreaks with water as the primary mode of
transmission and an onset year between 2009 and 2023. I kept single
exposures so that each outbreak contributed to one group.

Code

``` r

library(ggplot2)
data("waterborne", package = "finalproject")
water <- finalproject::waterborne_summary(waterborne)
water$excluded
```

    excluded
                        Mixed Other/Environmental water        Undetermined water
                           32                        96                       156 

Code

``` r

sum(water$summary$total) + sum(water$excluded)
```

    [1] 1458

Of 1,458 reports, I excluded 32 with mixed exposures, 96 with other or
environmental water and 156 with undetermined exposure. This left 1,174
outbreaks.

## Hospitalization reporting by exposure

I used `info_on_hospitalizations`, the number of people whose
hospitalization status was known. A positive value counted as having
information, even if no one was hospitalized. I grouped blank and zero
values together because neither established that anyone’s status was
known.

Code

``` r

results <- water$summary
results$exposure <- c("Drinking", "Treated recreation", "Untreated recreation")
knitr::kable(results[c("exposure", "total", "median_illnesses", "reported", "percent")],
             digits = Inf, col.names = c("Water", "Outbreaks", "Median illnesses",
                                       "With information", "With information (%)"))
```

| Water | Outbreaks | Median illnesses | With information | With information (%) |
|:---|---:|---:|---:|---:|
| Drinking | 438 | 3 | 405 | 92.46575 |
| Treated recreation | 560 | 5 | 511 | 91.25000 |
| Untreated recreation | 176 | 7 | 148 | 84.09091 |

The median outbreak size was 7 illnesses for untreated recreational
water, compared with 3 for drinking water. Despite the larger median
size, a smaller proportion of outbreaks in the untreated group had
hospitalization information (84.09091% vs. 92.46575%). This comparison
measures the availability of information. The hospitalization rate among
people who became ill is a separate question.

## Adjustment for year

The number of outbreaks varied by year and exposure. I plotted the
annual percentages with larger points for years with more reports within
each group.

Code

``` r

annual <- expand.grid(group = results$exposure, year = 2009:2023)
annual$percent <- as.vector(water$yearly)
annual$outbreaks <- as.vector(water$counts)
ggplot(annual, aes(year, percent)) +
  geom_line(color = "grey") +
  geom_point(aes(size = outbreaks), color = "blue") +
  facet_wrap(~group, ncol = 1) +
  scale_x_continuous(breaks = seq(2009, 2023, 2)) +
  labs(x = "Year", y = "Reports with information (%)", size = "Outbreaks") +
  theme_minimal(base_size = 11)
```

![Yearly reporting varies most for untreated recreational water, which
has fewer
outbreaks.](waterborne_files/figure-html/unnamed-chunk-3-1.png)

In 2020, all 6 untreated recreational water outbreaks had
hospitalization information. In 2021, only 6 of 11 did. The number of
reports with information was the same in both years, even though the
percentage fell from 100% to 54.54545%.

To compare the groups over the same distribution of years, I weighted
each annual percentage by that year’s share of the 1,174 outbreaks. All
three exposure groups had at least one report in each year.

Code

``` r

year_weights <- colSums(water$counts) / sum(water$counts)
adjusted <- as.vector(water$yearly %*% year_weights)
stopifnot(isTRUE(all.equal(adjusted, results$standardized)))
knitr::kable(results[c("exposure", "percent", "standardized")], digits = Inf,
             col.names = c("Water", "Observed (%)", "Year-standardized (%)"))
```

| Water                | Observed (%) | Year-standardized (%) |
|:---------------------|-------------:|----------------------:|
| Drinking             |     92.46575 |              92.82128 |
| Treated recreation   |     91.25000 |              91.09025 |
| Untreated recreation |     84.09091 |              84.15970 |

Standardization increased the gap between drinking water and untreated
recreational water from 8.374844 to 8.661577 percentage points.
Differences in the years when outbreaks occurred explain little of the
gap.

## Limitations

A report qualified even if only one person’s status was known. A useful
follow-up would be to compare the fraction of ill people with known
status among outbreaks of similar size. Reporting capacity also varies
across jurisdictions ([Kunz et al. 2024](#ref-Kunz2024)). If more severe
outbreaks receive closer follow-up, estimating hospitalization risk from
the available records alone could overstate that risk.

## References

Kunz, Jasen M., Hannah Lawinger, Shanna Miko, et al. 2024. “Surveillance
of Waterborne Disease Outbreaks Associated with Drinking Water — United
States, 2015–2020.” *MMWR Surveillance Summaries* 73 (1): 1–23.
<https://doi.org/10.15585/mmwr.ss7301a1>.
