# Run from the project root with Rscript inst/scripts/reporting-chart.R
load("data/waterborne.rda")
reports <- Filter(function(x) {
  identical(x$primary_mode, "Water") && x$year %in% 2009:2023
}, waterborne)
groups <- c("Drinking water", "Recreational water -- treated",
            "Recreational water -- untreated")
exposure <- vapply(reports, function(x) x$water_exposure, character(1))
known <- vapply(reports, function(x) {
  count <- as.numeric(x$info_on_hospitalizations)
  isTRUE(count > 0)
}, logical(1))
total <- as.integer(table(factor(exposure, levels = groups)))
reported <- as.integer(table(factor(exposure[known], levels = groups)))
percent <- 100 * reported / total
print(data.frame(groups, reported, total, percent))

dir.create("man/figures", showWarnings = FALSE)
png("man/figures/reporting.png", width = 1600, height = 590, res = 160)
par(mar = c(2.4, 0, 0, 0), family = "sans", fg = "#203850")
plot.new()
plot.window(xlim = c(-48, 141), ylim = c(0.4, 3.65), xaxs = "i", yaxs = "i")
y <- 3:1
rect(0, y - .22, 100, y + .22, col = "#E4EDF1", border = NA)
rect(0, y - .22, percent, y + .22, col = "#087B78", border = NA)
text(-2, y, c("Drinking water", "Treated recreation", "Untreated recreation"),
     adj = 1, col = "#203850")
text(103, y, sprintf("%.1f%%  (%d/%d)", percent, reported, total),
     adj = 0, col = "#203850", font = 2, cex = .9)
axis(1, at = seq(0, 100, 25), labels = paste0(seq(0, 100, 25), "%"),
     tick = FALSE, line = -0.7, col.axis = "#42596B", cex.axis = .9)
dev.off()
