# Redraw the paper's figure from the coefficients in Table 1.
# You don't need the survey for this one, just the published numbers.
source("code/plot_probabilities.R")

b <- read.csv("results/table1_model.csv")
coef_of <- function(name) b$coefficient[b$predictor == name]

people <- expand.grid(abortion_restrict = 1:4,
                      party = c("Strong Democrat", "Independent", "Strong Republican"),
                      female = 0:1, stringsAsFactors = FALSE)

# strong Democrats are the comparison group, so their party effect is 0
party_effect <- c("Strong Democrat" = 0, "Independent" = coef_of("Independent"),
                  "Strong Republican" = coef_of("Strong Republican"))

log_odds <- coef_of("Intercept") +
  coef_of("Abortion restrictiveness") * people$abortion_restrict +
  party_effect[people$party] +
  coef_of("Female") * people$female
people$probability <- round(plogis(log_odds), 3)

write.csv(people, "results/predicted_probabilities.csv", row.names = FALSE)
ggsave("results/predicted_probabilities.png", plot_probabilities(people),
       width = 8, height = 4.6, dpi = 200, bg = "white")
print(people)
