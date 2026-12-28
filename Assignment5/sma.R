# Simple Moving Average
sma <- function(data, period) {
  if (length(data) < period) stop("Data length should be greater than or equal to the period")
  sma_values <- numeric(length(data) - period + 1)
  for (i in 1:(length(data) - period + 1)) {
    sma_values[i] <- sum(data[i:(i + period - 1)]) / period
  }
  return(sma_values)
}
