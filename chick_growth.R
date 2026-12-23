# Load the packages
library(readr)
library(dplyr)
library(ggplot2)

# Read the chick data
chick_weight <- read_csv("chick_weight.csv")

# Graph 1: growth of all chicks
age_summary <- chick_weight %>%
  group_by(Time) %>%
  summarise(mean_weight = mean(weight))

ggplot(age_summary, aes(x = Time, y = mean_weight)) +
  geom_line() +
  geom_point() +
  labs(title = "Chick growth over 21 days",
       x = "Age (days)",
       y = "Average weight (g)")
ggsave("growth.png")

# Graph 2: growth by diet
diet_summary <- chick_weight %>%
  group_by(Time, Diet) %>%
  summarise(mean_weight = mean(weight))

ggplot(diet_summary, aes(x = Time, y = mean_weight, colour = factor(Diet))) +
  geom_line() +
  labs(title = "Chick growth by diet",
       x = "Age (days)",
       y = "Average weight (g)",
       colour = "Diet")
ggsave("growth_by_diet.png")

# Graph 3: weight on day 21
day21 <- chick_weight %>%
  filter(Time == 21)

ggplot(day21, aes(x = factor(Diet), y = weight)) +
  geom_boxplot() +
  labs(title = "Weight at day 21 by diet",
       x = "Diet",
       y = "Weight at day 21 (g)")
ggsave("day21_boxplot.png")

# Statistical test: compare average day 21 weight between diets
model <- aov(weight ~ factor(Diet), data = day21)
summary(model)
