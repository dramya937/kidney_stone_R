# Main analysis script for Kidney Stone Simpson's Paradox example (R)
library(tidyverse)
library(broom)
library(janitor)
library(here)

# load helper plot functions
source(here::here("R", "plot_functions.R"))

# read data
df <- read_csv(here::here("data", "simulated_kidney_stones.csv"))

# quick clean & summaries
df <- df %>% mutate(
  stone_size = factor(stone_size, levels=c("small","large")),
  treatment = factor(treatment, levels=c("A","B")),
  success = as.integer(success)
)

# aggregated tables
agg_by_treat <- df %>% group_by(treatment) %>% summarise(success=sum(success), n=n(), success_rate = mean(success))
agg_by_group <- df %>% group_by(stone_size, treatment) %>% summarise(success=sum(success), n=n(), success_rate = mean(success))

print("=== Aggregated by treatment ===")
print(agg_by_treat)
print("=== By stone size and treatment ===")
print(agg_by_group)

# Save aggregated CSVs for inspection
write_csv(agg_by_treat, here::here("data", "agg_by_treatment.csv"))
write_csv(agg_by_group, here::here("data", "agg_by_stone_treatment.csv"))

# Fit logistic regression models
m1 <- glm(success ~ treatment, data=df, family=binomial(link="logit"))
m2 <- glm(success ~ treatment + stone_size, data=df, family=binomial(link="logit"))
m3 <- glm(success ~ treatment * stone_size, data=df, family=binomial(link="logit"))

# Tidy model outputs
tidy_m1 <- broom::tidy(m1, conf.int=TRUE, exponentiate=TRUE)
tidy_m2 <- broom::tidy(m2, conf.int=TRUE, exponentiate=TRUE)
tidy_m3 <- broom::tidy(m3, conf.int=TRUE, exponentiate=TRUE)

write_csv(tidy_m1, here::here("data", "model_treatment_only.csv"))
write_csv(tidy_m2, here::here("data", "model_treatment_plus_size.csv"))
write_csv(tidy_m3, here::here("data", "model_treatment_interaction.csv"))

print("=== Model: treatment only ===")
print(tidy_m1)
print("=== Model: treatment + stone_size ===")
print(tidy_m2)
print("=== Model: interaction ===")
print(tidy_m3)

# Plots
p1 <- plot_success_by_group(df)
save_plot(p1, "success_by_group.png")

p2 <- plot_overall_success(df)
save_plot(p2, "overall_success.png")

print("Plots saved to /figs (success_by_group.png and overall_success.png)")
