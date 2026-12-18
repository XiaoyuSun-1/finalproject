# Run from the project root with Rscript inst/scripts/reporting-chart.R
load("data/waterborne.rda")
source("R/waterborne-summary.R")
results <- waterborne_summary(waterborne)
print(results$excluded)
print(results$summary)
total <- results$summary$total
reported <- results$summary$reported
percent <- results$summary$percent

dir.create("man/figures", showWarnings = FALSE)
png("man/figures/reporting.png", width = 1600, height = 590, res = 160)
par(mar = c(2.4, 0, 0, 0), family = "sans", fg = "darkblue")
plot.new()
plot.window(xlim = c(-48, 155), ylim = c(0.4, 3.65), xaxs = "i", yaxs = "i")
y <- 3:1
rect(0, y - .22, 100, y + .22, col = "aliceblue", border = NA)
rect(0, y - .22, percent, y + .22, col = "blue", border = NA)
text(-2, y, c("Drinking water", "Treated recreation", "Untreated recreation"),
     adj = 1, col = "darkblue")
text(103, y, sprintf("%s%%  (%d/%d)", format(percent, trim = TRUE), reported, total),
     adj = 0, col = "darkblue", font = 2, cex = .9)
axis(1, at = seq(0, 100, 25), labels = paste0(seq(0, 100, 25), "%"),
     tick = FALSE, line = -0.7, col.axis = "black", cex.axis = .9)
dev.off()
