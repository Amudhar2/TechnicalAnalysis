# BDA400 Assignment 2 - Load, analyse and display
# In RStudio: Session > Set Working Directory > To Source File Location
source("stock_functions.R")

stocks <- load_stock_data("portfolio.txt")

# Separate data frame for each symbol, e.g. AAPL_data, TD_TO_data
for (s in names(stocks)) assign(paste0(gsub(".", "_", s, fixed = TRUE), "_data"), stocks[[s]])

display_data(stocks)

statistics <- portfolio_statistics(stocks)
print(statistics, row.names = FALSE)
View(statistics)

for (s in names(stocks)) {
  plot_candles(stocks[[s]], s)
  plot_statistics(stocks[[s]], s)
}
