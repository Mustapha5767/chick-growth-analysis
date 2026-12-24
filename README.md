# Effect of Diet on Early Growth in Chicks

## Project Overview
This project looks at diet and chick growth from hatching to day 21. I used R to see how weight changed over time, compare four diets and look at differences between chicks on the same diet.


## Dataset
I used the **ChickWeight** dataset that comes with R. It has 578 weight records from 50 chicks on four diets. The data is from an existing experiment. I did not collect it.

| Variable | Description |
|---|---|
| weight | Body weight in grams |
| Time | Age of the chick in days |
| Chick | Chick number |
| Diet | Diet number (1 to 4) |

## Research Questions
1. How does chick weight change as they grow?
2. Which diet group has the highest average weight at day 21?
3. How different are chicks on the same diet?

## Analysis and Results

### 1. Chick Growth Over Time
**Graph:** Line graph

**Why I chose this graph:** It makes it easy to see how average weight changes over time.

![Chick growth](growth.png)

**Finding:** Chicks became heavier as they grew. The average weight was about 41 g at day 0 and 219 g at day 21.

### 2. Growth Comparison Across Diets
**Graph:** Coloured line graph

**Why I chose this graph:** Each diet has its own line, so it is easy to compare them.

![Growth by diet](growth_by_diet.png)

**Finding:** At day 21, Diet 3 had the highest average weight (about 270 g). Diet 1 had the lowest (about 178 g).

### 3. Weight Differences Among Chicks
**Graph:** Boxplot

**Why I chose this graph:** It shows the middle weight (median) and how spread out the weights are in each diet.

![Day 21 boxplot](day21_boxplot.png)

**Finding:** Chicks on the same diet had different weights. Diet 2 had the widest range. Diet 4 had the smallest.

### 4. Statistical Analysis
**Test:** One-way ANOVA

### 4. Statistical Analysis
**Test:** One-way ANOVA

**Why I chose this test:** I wanted to know if the differences in average weight between the four diets at day 21 could be due to chance.

**Result:** F(3, 41) = 4.66, p = 0.007

**What it means:** The p-value is below 0.05, so there is evidence that the average weights of the four diet groups are not all the same. However, the test does not show which diets differ from each other.

## Conclusion
As the chicks got older, they became heavier. By day 21, chicks on Diet 3 had the highest average weight, while those on Diet 1 had the lowest. The ANOVA test showed that the average weights of the four diet groups were not all the same.

## Tools
- R
- readr (reading data)
- dplyr (data manipulation)
- ggplot2 (graphs)
