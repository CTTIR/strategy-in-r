# How much does a change of rule cost?

[Read Strategy in R](https://cttir.github.io/strategy-in-r/) · [R script](analysis.R) · [Results](results.csv)

At each observation a forecaster chooses between the last available value and the mean of the last five. We charge one unit for each unit of absolute error. A third forecaster follows whichever of the two rules has accumulated less loss so far. The first prediction uses the last observation. The same convention resolves ties.

![How much does a change of rule cost?](comparison.png)

| Series | Last | Mean5 | Adaptive | Switches | Regret |
| --- | --- | --- | --- | --- | --- |
| Lake | 53.25 | 79.71 | 53.562 | 2 | 0.312 |
| River | 12658 | 11136 | 11376 | 1 | 240.2 |
| Flights | 3667 | 5800.4 | 3675 | 2 | 8 |

The plotted difference is cumulative regret against the better fixed rule up to that date. A negative value is possible. The forecaster may have switched between rules during two quite different runs. The table gives total losses, final regret and the number of switches. Check the first five dates by hand. Both forecasts need the same starting date for the comparison to hold.

An error in feet on Lake Huron has no common scale with an error in thousands of passengers. Compare the lines within each panel. A seasonal rule would be a useful third competitor for the monthly series. Specify it before looking at the last year.

## Repeat the calculation

Open the public-data directory of a [local copy](https://github.com/CTTIR/strategy-in-r/archive/refs/heads/main.zip) of this book in R. The script writes the figure and the unrounded results in the working directory. Keep a copy of the session information when comparing versions.

```r
source("analysis.R")
sessionInfo()
```

## Data and methods

- [LakeHuron](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/LakeHuron.html) · Brockwell and Davis, Time Series Theory and Methods. Annual water levels in feet.
- [Nile](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/Nile.html) · Cobb (1978). Annual flow at Aswan.
- [AirPassengers](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/AirPassengers.html) · Box and Jenkins (1976). Monthly international airline totals, in thousands.
- [R Core Team](https://www.R-project.org/). R 4.6.2. See also the references in the linked data documentation.
