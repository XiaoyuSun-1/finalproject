waterborne_summary <- function(records) {
  reports <- Filter(function(x) {
    identical(x$primary_mode, "Water") && x$year %in% 2009:2023
  }, records)
  groups <- c("Drinking water", "Recreational water -- treated",
              "Recreational water -- untreated")
  exposure <- vapply(reports, function(x) x$water_exposure, character(1))
  known <- vapply(reports, function(x) {
    count <- as.numeric(x$info_on_hospitalizations)
    isTRUE(count > 0)
  }, logical(1))
  illnesses <- vapply(reports, function(x) as.numeric(x$illnesses), numeric(1))
  included <- exposure %in% groups
  excluded <- exposure[!included]
  excluded[grepl(";", excluded)] <- "Mixed"

  by_group <- lapply(groups, function(group) {
    rows <- exposure == group
    data.frame(exposure = group, total = sum(rows), reported = sum(known[rows]),
               percent = 100 * mean(known[rows]),
               median_illnesses = stats::median(illnesses[rows], na.rm = TRUE))
  })
  year <- vapply(reports, function(x) as.integer(x$year), integer(1))
  counts <- table(factor(exposure, levels = groups), factor(year, levels = 2009:2023))
  stopifnot(all(counts > 0))
  with_info <- table(factor(exposure[known], levels = groups),
                     factor(year[known], levels = 2009:2023))
  # Give each group the year distribution of all included outbreaks.
  year_weights <- colSums(counts) / sum(counts)
  summary <- do.call(rbind, by_group)
  summary$standardized <- 100 * as.vector((with_info / counts) %*% year_weights)
  list(summary = summary, excluded = table(excluded), counts = counts,
       yearly = 100 * with_info / counts)
}
