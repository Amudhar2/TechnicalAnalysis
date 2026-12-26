# BDA400 Assignment 2 - Utility functions
library(quantmod)
library(TTR)

# Read portfolio.txt and download each symbol from Yahoo Finance.
# Returns a named list of data frames (one per symbol).
load_stock_data <- function(file = "portfolio.txt",
                            from = Sys.Date() - 365, to = Sys.Date()) {
  if (!file.exists(file)) stop("Cannot find ", file, ". Check the working directory.")
  symbols <- trimws(readLines(file, warn = FALSE))
  symbols <- unique(symbols[symbols != ""])
  stocks <- list()
  for (s in symbols) {
    x <- tryCatch(getSymbols(s, src = "yahoo", from = from, to = to, auto.assign = FALSE),
                  error = function(e) { message("Skipped ", s, ": ", conditionMessage(e)); NULL })
    if (is.null(x)) next
    x <- na.omit(x)
    df <- data.frame(Date = index(x), coredata(x))
    names(df) <- c("Date", "Open", "High", "Low", "Close", "Volume", "Adjusted")
    stocks[[s]] <- df
  }
  stocks
}

# Base R has no statistical mode. Prices rarely repeat to the cent,
# so prices are rounded to the nearest dollar first.
get_mode <- function(v, digits = 0) {
  v <- round(v, digits)
  u <- unique(v)
  u[which.max(tabulate(match(v, u)))]
}

# Statistics on the closing price of one stock.
calculate_statistics <- function(df, symbol = "") {
  close <- df$Close
  data.frame(
    Symbol = symbol,
    Days   = length(close),
    Last   = round(tail(close, 1), 2),
    SMA20  = round(tail(SMA(close, n = 20), 1), 2),
    SMA50  = round(tail(SMA(close, n = 50), 1), 2),
    Mean   = round(mean(close), 2),
    Median = round(median(close), 2),
    Mode   = get_mode(close),
    SD     = round(sd(close), 2)
  )
}

# One summary table for the whole portfolio.
portfolio_statistics <- function(stocks) {
  do.call(rbind, Map(calculate_statistics, stocks, names(stocks)))
}

# Print the first and last rows of each stock's data frame.
display_data <- function(stocks, n = 5) {
  for (s in names(stocks)) {
    cat("\n=====", s, ":", nrow(stocks[[s]]), "trading days =====\n")
    cat("First", n, "rows:\n"); print(head(stocks[[s]], n), row.names = FALSE)
    cat("Last", n, "rows:\n");  print(tail(stocks[[s]], n), row.names = FALSE)
  }
}

# Candlestick chart with volume, 20 and 50 day averages and Bollinger Bands.
plot_candles <- function(df, symbol) {
  x <- xts(df[, -1], order.by = df$Date)
  chartSeries(x, name = symbol, theme = chartTheme("white"),
              TA = "addVo(); addSMA(n = 20, col = 'blue'); addSMA(n = 50, col = 'red'); addBBands()")
}

# Line chart of the close with mean and median reference lines.
plot_statistics <- function(df, symbol) {
  plot(df$Date, df$Close, type = "l", main = paste(symbol, "- Close, Mean and Median"),
       xlab = "Date", ylab = "Price")
  abline(h = mean(df$Close), col = "red", lty = 2)
  abline(h = median(df$Close), col = "darkgreen", lty = 3)
  legend("topleft", c("Close", "Mean", "Median"),
         col = c("black", "red", "darkgreen"), lty = c(1, 2, 3), bty = "n")
}
