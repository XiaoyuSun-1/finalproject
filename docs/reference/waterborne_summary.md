# Hospitalization reporting by water exposure

Summarizes waterborne outbreaks in 2009 to 2023. A positive count of
people with known hospitalization status indicates reporting.
Standardization uses the pooled year distribution of the three exposure
groups. Each group must have reports in every year.

## Usage

``` r
waterborne_summary(records)
```

## Arguments

- records:

  A list of outbreak reports in the format of
  [`waterborne`](https://xiaoyusun-1.github.io/finalproject/reference/waterborne.md).

## Value

A list containing the group summary, excluded exposure counts, annual
counts and annual reporting percentages.
