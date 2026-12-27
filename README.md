# TechnicalAnalysis

BDA400 Data Science Tools and Techniques, CDI College
Angad Singh Mudhar

## Assignment 2: Technical Analysis using R (Preliminary Stage)

I used R and the quantmod package to load one year of stock data for
AAPL, MSFT, TD.TO, RY.TO and SHOP.TO, calculate statistics and draw charts.

## Files (in Assignment2)

- install_packages.R: installs quantmod, TTR, xts and zoo
- portfolio.txt: list of stock symbols
- stock_functions.R: loading, statistics, display and chart functions
- main_display.R: runs the full analysis
- charts.pdf: saved charts

## How to run

1. Open main_display.R in RStudio.
2. Run install_packages.R once.
3. Choose Session > Set Working Directory > To Source File Location.
4. Select all the code in main_display.R and click Run.

An internet connection is needed to download the stock data.

## Statistics

Last close, 20 day and 50 day moving averages, mean, median, mode
and standard deviation.
