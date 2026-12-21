series <- list(Lake = datasets::LakeHuron, River = datasets::Nile,
               Flights = datasets::AirPassengers)
play <- function(z) {
  i <- 6:length(z)
  one <- z[i - 1]
  five <- vapply(i, function(j) mean(z[(j - 5):(j - 1)]), 0.0)
  a <- abs(one - z[i])
  b <- abs(five - z[i])
  history <- c(0, head(cumsum(a - b), -1))
  take_one <- history <= 0
  chosen <- ifelse(take_one, a, b)
  regret <- cumsum(chosen) - pmin(cumsum(a), cumsum(b))
  data.frame(year = as.numeric(time(z))[i], a, b, chosen, take_one, regret)
}
paths <- lapply(series, play)
result <- do.call(rbind, lapply(names(paths), function(nm) {
  x <- paths[[nm]]
  data.frame(Series = nm, Last = sum(x$a), Mean5 = sum(x$b),
             Adaptive = sum(x$chosen), Switches = sum(diff(x$take_one) != 0),
             Regret = tail(x$regret, 1))
}))
write.csv(result, "results.csv", row.names = FALSE)
print(result)
png("comparison.png", width = 1680, height = 870, res = 175,
    bg = "#f4f7f8", pointsize = 12)
par(mar = c(4, 5, 3, 1), las = 1, fg = "#355670",
    col.lab = "#153451", col.axis = "#355670", col.main = "#153451",
    bty = "l", mgp = c(2.8, .75, 0))
ink <- c("#126577", "#be5429", "#5847a3")
par(mfrow = c(1, 3), mar = c(4, 4, 3, 0.8))
for (i in seq_along(paths)) {
  x <- paths[[i]]
  plot(x$year, x$regret, type = "s", xlab = "Year", ylab = "",
       ylim = range(0, x$regret), main = names(paths)[i], col = ink[i], lwd = 2)
  abline(h = 0, col = "#819bae", lty = 2)
  mtext("Cumulative regret", side = 2, line = 2.5, las = 0, cex = .8)
}
invisible(dev.off())
