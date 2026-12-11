# Plant Data Visualisation in R

An R project using ggplot2 to visualise two built-in plant datasets, `CO2` and
`PlantGrowth`. For each dataset it draws a histogram of a continuous variable and a
pie chart of a categorical variable, then explains which chart suits which type of data.

**Author:** Dave Oduong

## Datasets

Both are built into base R (the `datasets` package), so no download is needed.

| Dataset | Rows | Description |
|---------|------|-------------|
| `CO2` | 84 | Carbon dioxide uptake in grass plants |
| `PlantGrowth` | 30 | Dried weight of plants under a control and two treatments |

## Project progress

| Step | Status |
|------|--------|
| CO2 histogram and pie chart | Done |
| CO2 interpretation | Done |
| PlantGrowth histogram and pie chart | Done |
| PlantGrowth interpretation | Done |

## Tools

R, RStudio, `ggplot2`, `dplyr`, Git and GitHub.

## Project structure

```
├── README.md
├── scripts/
│   ├── 01_co2_plots.R
│   └── 02_plantgrowth_plots.R
├── figures/          # saved plots (4 PNG files)
└── data/             # local CSV copies of CO2 and PlantGrowth
```

## How to run

1. Clone the repo and open `r-plant-data-visualisation.Rproj` in RStudio, so the working
   directory is the project root.
2. Install the packages:
   ```r
   install.packages(c("ggplot2", "dplyr"))
   ```
3. Run the scripts:
   ```r
   source("scripts/01_co2_plots.R")
   source("scripts/02_plantgrowth_plots.R")
   ```

Both datasets are built into R, so no download is needed. The plots are saved to `figures/`.

## CO2 dataset

**Script:** `scripts/01_co2_plots.R`  
**Output:** `figures/co2_histogram.png`, `figures/co2_pie_type.png`, `data/CO2.csv`

`CO2` records carbon dioxide uptake in grass plants (84 rows, 5 columns). Two plots were
drawn: a histogram of the continuous variable `uptake` and a pie chart of the categorical
variable `Type` (plant origin).

![CO2 histogram](figures/co2_histogram.png)
![CO2 pie chart](figures/co2_pie_type.png)

| `uptake` statistic | Value |
|--------------------|-------|
| Minimum | 7.70 |
| Median | 28.30 |
| Mean | 27.21 |
| Maximum | 45.50 |

**Interpretation:** The histogram shows that CO2 uptake ranges from about 7.7 to 45.5
umol/m^2 sec, with observations spread across both low and high uptake rates rather than
clustering around one value. The pie chart shows that plants from Quebec and Mississippi
each make up 50% of the observations (42 rows each), so the data is balanced by origin.
A histogram suits `uptake` because it groups a continuous measurement into intervals and
shows the shape of the distribution. A pie chart suits `Type` because it shows the share
of each discrete category. A pie chart for `uptake` would hide the distribution, and a
histogram for `Type` makes no sense because origin is a nominal category, not a number.

## PlantGrowth dataset

**Script:** `scripts/02_plantgrowth_plots.R`  
**Output:** `figures/plantgrowth_histogram.png`, `figures/plantgrowth_pie_group.png`, `data/PlantGrowth.csv`

`PlantGrowth` records the dried weight of 30 plants grown under a control condition and
two treatments. Two plots were drawn: a histogram of the continuous variable `weight` and
a pie chart of the categorical variable `group`.

![PlantGrowth histogram](figures/plantgrowth_histogram.png)
![PlantGrowth pie chart](figures/plantgrowth_pie_group.png)

| `weight` statistic | Value |
|--------------------|-------|
| Minimum | 3.59 |
| Median | 5.16 |
| Mean | 5.07 |
| Maximum | 6.31 |

**Interpretation:** The histogram shows that dried plant weights range from about 3.6 to
6.3, with most plants between roughly 4.5 and 5.5, and the mean (5.07) is close to the
median (5.16), so the distribution is fairly symmetric. The pie chart shows that the
control group and the two treatment groups each make up 33.3% of the plants (10 plants
each), so the experiment is balanced. A histogram suits `weight` because it groups a
continuous measurement into intervals and shows the shape of the distribution. A pie chart
suits `group` because it shows the share of each discrete category. Because the groups are
equal in size, the pie chart is not very informative here, and a boxplot of `weight` by
`group` would be a better way to compare the treatments.