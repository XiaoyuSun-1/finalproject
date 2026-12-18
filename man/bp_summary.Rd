\name{bp_summary}
\alias{bp_summary}
\title{Survey-weighted percentages of missing blood pressure readings}
\usage{bp_summary(design, groups)}
\arguments{
  \item{design}{A survey design containing a numeric missing_bp indicator equal to one for a missing reading and zero otherwise.}
  \item{groups}{A one-sided formula specifying the grouping variables in the design.}
}
\description{Estimates the percentage missing a systolic reading within each group using the survey design.}
\value{A data frame with group labels, percentages and lower and upper 95 percent confidence limits.}
