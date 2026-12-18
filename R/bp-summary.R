bp_summary <- function(design, groups) {
  estimates <- survey::svyby(~missing_bp, groups, design, survey::svymean,
                             vartype = "ci", keep.names = FALSE)
  estimates[c("missing_bp", "ci_l", "ci_u")] <-
    100 * estimates[c("missing_bp", "ci_l", "ci_u")]
  estimates
}
