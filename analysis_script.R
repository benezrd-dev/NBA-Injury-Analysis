library(tidyverse)
library(broom)

# 1. Loads and preps the data
nba_data <- read_csv("data/NBA_Injuries_Enriched.csv") %>%
  rename_all(tolower) %>%
  mutate(severe_injury = ifelse(days_missed > 14, 1, 0))

# MODEL 1: POISSON REGRESSION (Playoffs, Workload, Position)
poisson_model <- glm(games_missed ~ age + minutes_played + court_position + is_playoffs, 
                     family = "poisson", data = nba_data)

poisson_results <- tidy(poisson_model, exponentiate = TRUE, conf.int = TRUE) %>%
  filter(term %in% c("is_playoffsTRUE", "minutes_played", "court_positionFrontcourt")) %>% 
  mutate(term = recode(term, 
                       "is_playoffsTRUE" = "Playoff Intensity",
                       "minutes_played" = "Workload Paradox",
                       "court_positionFrontcourt" = "Court Position (Frontcourt)"))

plot_7 <- ggplot(poisson_results, aes(x = estimate, y = reorder(term, estimate))) +
  geom_vline(xintercept = 1, linetype = "dashed", color = "#C8102E", linewidth = 1) + 
  geom_pointrange(aes(xmin = conf.low, xmax = conf.high), color = "#1D428A", linewidth = 1.5, size = 1.2) +
  labs(
    title = "Poisson Regression Model: Key Findings",
    subtitle = "Incidence Rate Ratios (IRR).\nValues < 1 indicate a drop in expected games missed.",
    x = "Incidence Rate Ratio (IRR)",
    y = ""
  ) +
  theme_minimal(base_size = 16) +
  theme(
    plot.title = element_text(face = "bold"),
    plot.subtitle = element_text(lineheight = 1.2),
    axis.text.y = element_text(size = 14, face = "bold")
  )

ggsave("slide7_poisson_final.png", plot = plot_7, width = 9, height = 5, dpi = 300)

# MODEL 2: LOGISTIC REGRESSION (Playoffs, Age)
logistic_model <- glm(severe_injury ~ age + minutes_played + court_position + is_playoffs, 
                      family = "binomial", data = nba_data)

logistic_results <- tidy(logistic_model, exponentiate = TRUE, conf.int = TRUE) %>%
  filter(term %in% c("is_playoffsTRUE", "age")) %>% 
  mutate(term = recode(term, 
                       "is_playoffsTRUE" = "Playoff Intensity",
                       "age" = "Age Factor"))

plot_8 <- ggplot(logistic_results, aes(x = estimate, y = reorder(term, estimate))) +
  geom_vline(xintercept = 1, linetype = "dashed", color = "#C8102E", linewidth = 1) + 
  geom_pointrange(aes(xmin = conf.low, xmax = conf.high), color = "#F58426", linewidth = 1.5, size = 1.2) +
  labs(
    title = "Logistic Regression Model: Key Findings",
    subtitle = "Odds Ratios (OR).\nValues < 1 indicate lower odds of crossing the severe 14-day threshold.",
    x = "Odds Ratio (OR)",
    y = ""
  ) +
  theme_minimal(base_size = 16) +
  theme(
    plot.title = element_text(face = "bold"),
    plot.subtitle = element_text(lineheight = 1.2),
    axis.text.y = element_text(size = 14, face = "bold")
  )

ggsave("slide8_logistic_final.png", plot = plot_8, width = 9, height = 5, dpi = 300)
