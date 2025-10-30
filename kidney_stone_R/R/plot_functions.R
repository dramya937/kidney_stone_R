# Helper plotting functions for the Kidney Stone project (ggplot2)

library(ggplot2)
library(dplyr)
library(here)

save_plot <- function(p, filename, width=7, height=5) {
  ggsave(filename = here::here("figs", filename), plot = p, width = width, height = height)
}

plot_success_by_group <- function(df) {
  df %>%
    group_by(stone_size, treatment) %>%
    summarise(success_rate = mean(success), n = n(), .groups="drop") %>%
    ggplot(aes(x=stone_size, y=success_rate, fill=treatment)) +
    geom_col(position = position_dodge(width=0.7), width=0.6) +
    geom_text(aes(label = scales::percent(success_rate, accuracy=0.1)), 
              position = position_dodge(width=0.7), vjust = -0.5) +
    scale_y_continuous(labels = scales::percent_format(accuracy=1), limits = c(0,1)) +
    labs(title = "Success rates by stone size and treatment",
         x = "Stone size", y = "Success rate", fill = "Treatment") +
    theme_minimal(base_size = 13)
}

plot_overall_success <- function(df) {
  df %>%
    group_by(treatment) %>%
    summarise(success_rate = mean(success), n = n(), .groups="drop") %>%
    ggplot(aes(x=treatment, y=success_rate)) +
    geom_col(width=0.5) +
    geom_text(aes(label = scales::percent(success_rate, accuracy=0.1)), vjust = -0.5) +
    scale_y_continuous(labels = scales::percent_format(accuracy=1), limits = c(0,1)) +
    labs(title = "Overall success rate by treatment", x = "Treatment", y = "Success rate") +
    theme_minimal(base_size = 13)
}
