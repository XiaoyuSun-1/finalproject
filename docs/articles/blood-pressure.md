# Who is missing a blood pressure reading?

## Abstract

I used NHANES data from 2009–2012 to examine how often adults lacked a
systolic blood pressure reading and whether missing readings affected
the estimated mean. Among 11,378 eligible adults, the weighted
percentage missing a reading was 5.217116% at ages 20–39 and 3.224602%
at ages 60 and older. Reweighting the available readings to match the
age, sex and survey cycle distribution of all eligible adults lowered
the mean by 0.07493385 mm Hg.

## Study sample and survey weights

I used `NHANESraw` from the [NHANES R
package](https://cran.r-project.org/package=NHANES). The package
provides an educational extract of the National Center for Health
Statistics examination surveys for 2009–2010 and 2011–2012. I used the
raw version because it keeps the examination weights, strata and
sampling units. Each row represents one person.

I defined a missing reading as a missing value of `BPSysAve`, the
combined systolic measure in mm Hg. NHANES records repeated
measurements, so I also checked the three individual readings ([Ostchega
et al. 2012](#ref-Ostchega2012)).

Code

``` r

library(NHANES)
library(dplyr)
library(survey)
library(ggplot2)

adults <- NHANESraw |>
  filter(Age >= 20, WTMEC2YR > 0) |>
  mutate(age_group = cut(Age, breaks = c(20, 40, 60, Inf), right = FALSE,
                         labels = c("20-39", "40-59", "60+")),
         missing_bp = as.numeric(is.na(BPSysAve)),
         weight = WTMEC2YR / 2)

design <- svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~weight,
                    nest = TRUE, data = adults)
c(total = nrow(NHANESraw), missing_age = sum(is.na(NHANESraw$Age)),
  under_20 = sum(NHANESraw$Age < 20, na.rm = TRUE),
  excluded_weight = with(NHANESraw, sum(Age >= 20 &
    (is.na(WTMEC2YR) | WTMEC2YR <= 0), na.rm = TRUE)),
  included = nrow(adults))
```

              total     missing_age        under_20 excluded_weight        included
              20293               0            8515             400           11378 

Of 20,293 people, 8,515 were under 20 and 400 adults had no positive
examination weight. Everyone had a recorded age. This left 11,378
adults. I divided each two-year weight by two to combine the cycles
following the [CDC weighting
guidance](https://wwwn.cdc.gov/nchs/nhanes/tutorials/weighting.aspx).

## Missing readings by age

Of the 11,378 eligible adults, 526 lacked a combined reading. I checked
whether any of these adults had an individual reading that was left out
of the combined measure. All 526 were missing all three readings. The
quartiles below describe the observed readings in mm Hg, without survey
weights.

Code

``` r

individual <- adults[c("BPSys1", "BPSys2", "BPSys3")]
table(missing_average = adults$missing_bp, readings = rowSums(!is.na(individual)))
```

                   readings
    missing_average     0     1     2     3
                  0     0   135   626 10091
                  1   526     0     0     0

Code

``` r

counts <- adults |>
  group_by(age_group) |>
  summarise(n = n(), missing = sum(missing_bp),
            q1 = quantile(BPSysAve, .25, na.rm = TRUE),
            median = median(BPSysAve, na.rm = TRUE),
            q3 = quantile(BPSysAve, .75, na.rm = TRUE))
knitr::kable(counts, digits = Inf, col.names = c("Age", "Adults", "Missing", "Q1", "Median", "Q3"))
```

| Age   | Adults | Missing |  Q1 | Median |  Q3 |
|:------|-------:|--------:|----:|-------:|----:|
| 20-39 |   3911 |     216 | 105 |    113 | 121 |
| 40-59 |   3775 |     170 | 111 |    120 | 130 |
| 60+   |   3692 |     140 | 119 |    131 | 144 |

Among adults with a reading, median systolic blood pressure rose from
113 mm Hg at ages 20–39 to 131 mm Hg at ages 60 and older. Given this
difference, underrepresenting younger adults could raise the overall
mean.

Code

``` r

library(finalproject)
by_age <- bp_summary(design, ~age_group)
by_sex <- bp_summary(design, ~age_group + Sex)
by_cycle <- bp_summary(design, ~age_group + SurveyYr)
knitr::kable(by_age, digits = Inf, col.names = c("Age", "Missing (%)", "Lower 95%", "Upper 95%"))
```

| Age   | Missing (%) | Lower 95% | Upper 95% |
|:------|------------:|----------:|----------:|
| 20-39 |    5.217116 |  3.931994 |  6.502238 |
| 40-59 |    3.644162 |  2.465081 |  4.823244 |
| 60+   |    3.224602 |  2.296334 |  4.152869 |

Code

``` r

ggplot(by_age, aes(missing_bp, age_group)) +
  geom_segment(aes(x = ci_l, xend = ci_u, yend = age_group), linewidth = 0.8) +
  geom_point(size = 3, color = "blue") +
  scale_x_continuous(limits = c(0, 7)) +
  scale_y_discrete(limits = rev(levels(adults$age_group))) +
  labs(x = "Adults missing a systolic reading (%)", y = "Age",
       caption = "Lines give design-based 95% confidence intervals.") +
  theme_minimal(base_size = 12)
```

![The youngest group has the highest estimated percentage of missing
readings.](blood-pressure_files/figure-html/unnamed-chunk-4-1.png)

The estimated percentage missing a reading was 1.992514 percentage
points higher in the youngest group than in the oldest group. The 95%
confidence intervals account for the NHANES sampling design.

## Results by sex and survey cycle

Code

``` r

knitr::kable(by_sex, digits = Inf,
             col.names = c("Age", "Sex", "Missing (%)", "Lower 95%", "Upper 95%"))
```

| Age   | Sex    | Missing (%) | Lower 95% | Upper 95% |
|:------|:-------|------------:|----------:|----------:|
| 20-39 | female |    6.269217 |  4.661049 |  7.877386 |
| 40-59 | female |    4.484878 |  2.956172 |  6.013584 |
| 60+   | female |    3.619223 |  2.567112 |  4.671334 |
| 20-39 | male   |    4.149250 |  2.745802 |  5.552698 |
| 40-59 | male   |    2.762841 |  1.600716 |  3.924967 |
| 60+   | male   |    2.737366 |  1.489051 |  3.985682 |

Code

``` r

knitr::kable(by_cycle, digits = Inf,
             col.names = c("Age", "Cycle", "Missing (%)", "Lower 95%", "Upper 95%"))
```

| Age   | Cycle   | Missing (%) | Lower 95% | Upper 95% |
|:------|:--------|------------:|----------:|----------:|
| 20-39 | 2009_10 |    5.474949 |  3.404457 |  7.545441 |
| 40-59 | 2009_10 |    3.487748 |  1.787319 |  5.188178 |
| 60+   | 2009_10 |    3.473923 |  2.039542 |  4.908305 |
| 20-39 | 2011_12 |    4.959498 |  3.424133 |  6.494863 |
| 40-59 | 2011_12 |    3.798646 |  2.159088 |  5.438204 |
| 60+   | 2011_12 |    2.991509 |  1.782444 |  4.200574 |

Adults aged 20–39 had the highest estimated percentage missing a reading
in each survey cycle and for both sexes. Among men, the estimates for
ages 40–59 and 60 or older were almost identical (2.762841% and
2.737366%). The clearest difference was between the youngest group and
the other two.

## Reweighting the available readings

I formed 12 groups from the three age categories, two sexes and two
survey cycles. Within each group, I divided the sum of examination
weights for all eligible adults by the sum for adults with readings.
Multiplying each observed weight by this ratio restored the group’s
share of the weighted sample.

Code

``` r

cells <- adults |>
  group_by(age_group, Sex, SurveyYr) |>
  summarise(target = sum(weight), observed = sum(weight[missing_bp == 0]),
            .groups = "drop")
stopifnot(all(cells$observed > 0))
readings <- adults |>
  filter(missing_bp == 0) |>
  left_join(cells, by = c("age_group", "Sex", "SurveyYr")) |>
  mutate(adjusted = weight * target / observed)
before <- with(readings, weighted.mean(BPSysAve, weight))
after <- with(readings, weighted.mean(BPSysAve, adjusted))
data.frame(original = before, adjusted = after, change = after - before) |>
  knitr::kable(digits = Inf)
```

| original | adjusted |      change |
|---------:|---------:|------------:|
| 120.9858 | 120.9108 | -0.07493385 |

The estimated mean fell from 120.9858 to 120.9108 mm Hg, a decrease of
0.07493385 mm Hg.

## Limitations and sensitivity

This calculation assumes that within each group, adults with and without
a reading have similar mean systolic blood pressure. To check how much
that assumption matters, I varied the mean for adults without readings
by 10 mm Hg in either direction within each group.

Code

``` r

missing_share <- weighted.mean(adults$missing_bp, adults$weight)
offset <- c(-10, 0, 10)
knitr::kable(data.frame(difference = offset, mean_bp = after + offset * missing_share),
             digits = Inf, col.names = c("Assumed difference (mm Hg)", "Mean (mm Hg)"))
```

| Assumed difference (mm Hg) | Mean (mm Hg) |
|---------------------------:|-------------:|
|                        -10 |     120.4994 |
|                          0 |     120.9108 |
|                         10 |     121.3223 |

Only 4.114539% of the weighted sample lacked a reading. A 10 mm Hg
difference within each group would therefore shift the overall mean by
0.4114539 mm Hg in either direction. That shift is larger than the
change from reweighting alone. The missing readings prevent me from
estimating the size or direction of the actual difference.

## References

Ostchega, Yechiam, Guangyu Zhang, Paul Sorlie, et al. 2012. “Blood
Pressure Randomized Methodology Study Comparing Automatic Oscillometric
and Mercury Sphygmomanometer Devices: National Health and Nutrition
Examination Survey, 2009–2010.” *National Health Statistics Reports*,
no. 59: 1–15. <https://pubmed.ncbi.nlm.nih.gov/24984529/>.
