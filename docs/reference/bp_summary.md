# Survey-weighted percentages of missing blood pressure readings

Estimates the percentage missing a systolic reading within each group
using the survey design.

## Usage

``` r
bp_summary(design, groups)
```

## Arguments

- design:

  A survey design containing a numeric missing_bp indicator equal to one
  for a missing reading and zero otherwise.

- groups:

  A one-sided formula specifying the grouping variables in the design.

## Value

A data frame with group labels, percentages and lower and upper 95
percent confidence limits.
