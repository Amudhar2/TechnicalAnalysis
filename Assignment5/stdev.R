# Population standard deviation (divides by n)
stdev <- function(data) {
  mean_value <- sum(data) / length(data)
  squared_diff <- (data - mean_value)^2
  variance <- sum(squared_diff) / length(squared_diff)
  standard_deviation <- sqrt(variance)
  return(standard_deviation)
}
