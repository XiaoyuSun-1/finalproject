\name{waterborne_summary}
\alias{waterborne_summary}
\title{Hospitalization reporting by water exposure}
\usage{waterborne_summary(records)}
\arguments{\item{records}{A list of outbreak reports in the format of \code{\link{waterborne}}.}}
\description{Summarizes waterborne outbreaks in 2009 to 2023. A positive count of people with known hospitalization status indicates reporting. Standardization uses the pooled year distribution of the three exposure groups. Each group must have reports in every year.}
\value{A list containing the group summary, excluded exposure counts, annual counts and annual reporting percentages.}
