# Run from inside this folder:  Rscript main.R [prices.csv]
for (f in c("sma.R", "ema.R", "macd.R", "stdev.R", "linreg.R", "rsi.R",
            "stoch_rsi.R", "crossover.R", "crossunder.R")) source(f)

data <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)
arr2 <- c(18, 20, 22, 18, 15, 12, 10, 11, 13)
prices <- c(45, 50, 48, 55, 52, 49, 58, 60, 65, 62, 64, 61, 66, 70, 68,
            72, 69, 74, 71, 76, 78, 75, 80, 77)

print(sma(data, 3))
print(ema(data, 3))
print(macd(c(100, 105, 110, 115, 120, 125, 130), 3, 5, 2))
print(stdev(data))
print(linreg(data, 5, 0))
print(rsi(prices, 5))
print(stoch_rsi(prices, 14, 3, 3))
print(crossover(data, arr2))
print(crossunder(data, arr2))

# Optional: your own stock data (CSV with a Close column, oldest row first)
args <- commandArgs(trailingOnly = TRUE)
if (length(args) == 1) {
  close <- read.csv(args[1])$Close
  print(tail(rsi(close, 14)))
  m <- macd(close, 12, 26, 9)
  print(tail(crossover(m$macd_line, m$signal_line)))
}
