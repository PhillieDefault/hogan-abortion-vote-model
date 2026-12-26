# Do Marylanders with more restrictive views on abortion lean toward Larry Hogan,
# even after you account for their party?
# Data: YouGov survey of Maryland likely voters, October 2024 (500 people)
#
# Run it from the main folder:  Rscript code/hogan_model.R
# To test it without the survey: Rscript code/make_practice_data.R
#                                Rscript code/hogan_model.R data/practice_data.csv results/practice

library(ggplot2)

args <- commandArgs(trailingOnly = TRUE)
data_file  <- if (length(args) >= 1) args[1] else "data/yougov_md_oct2024.csv"
out_folder <- if (length(args) >= 2) args[2] else "results/rerun"
if (!file.exists(data_file)) stop("Can't find ", data_file, ". See data/README.md.")
dir.create(out_folder, showWarnings = FALSE, recursive = TRUE)

md <- read.csv(data_file)

# 1. Recode ---------------------------------------------------------------

# DV: 1 = plans to vote for Hogan, 0 = anyone else or undecided
md$hogan_vote <- ifelse(md$Question2 == 2, 1, 0)

# IV: 1 = legal and generally available ... 4 = never legal. 9 is "not sure," so drop it.
md$abortion_restrict <- ifelse(md$Question16 == 9, NA, md$Question16)

# Party: 1 = strong Democrat ... 7 = strong Republican. 8 and 9 are "not sure" and "don't know."
md$pid7_clean <- ifelse(md$pid7 %in% c(8, 9), NA, md$pid7)
md$party <- factor(md$pid7_clean, levels = 1:7,
                   labels = c("Strong Democrat", "Not very strong Democrat", "Lean Democrat",
                              "Independent", "Lean Republican", "Not very strong Republican",
                              "Strong Republican"))

# Gender: 1 = woman, 0 = man
md$female <- ifelse(md$gender == 2, 1, 0)

# Keep only people with an answer on every variable
used <- md[complete.cases(md[, c("hogan_vote", "abortion_restrict", "party", "female")]), ]
cat("In the survey:", nrow(md), "\nIn the model:", nrow(used), "\n\n")

# 2. Look at the raw relationship first ------------------------------------

tab <- table(used$abortion_restrict, used$hogan_vote)
cat("Percent voting for Hogan at each abortion position:\n")
print(round(prop.table(tab, 1)[, "1"] * 100, 1))
print(suppressWarnings(chisq.test(tab)))   # warns when a cell is small

simple <- glm(hogan_vote ~ abortion_restrict, data = used, family = binomial)
print(summary(simple)$coefficients)

# 3. Full model ------------------------------------------------------------

# Party goes in as a factor so R doesn't treat the steps between categories as equal
full <- glm(hogan_vote ~ abortion_restrict + party + female, data = used, family = binomial)

table1 <- as.data.frame(summary(full)$coefficients)
names(table1) <- c("coefficient", "se", "z", "p_value")
table1$odds_ratio <- exp(table1$coefficient)
table1 <- cbind(predictor = rownames(table1), round(table1, 3))
print(table1, row.names = FALSE)
write.csv(table1, file.path(out_folder, "table1_model.csv"), row.names = FALSE)

# 4. Predicted probabilities ------------------------------------------------

# Log odds are hard to picture, so turn them into a chance of voting for Hogan
people <- expand.grid(abortion_restrict = 1:4,
                      party = c("Strong Democrat", "Independent", "Strong Republican"),
                      female = 0:1)
people$probability <- predict(full, newdata = people, type = "response")
write.csv(people, file.path(out_folder, "predicted_probabilities.csv"), row.names = FALSE)

source("code/plot_probabilities.R")
ggsave(file.path(out_folder, "predicted_probabilities.png"), plot_probabilities(people),
       width = 8, height = 4.6, dpi = 200, bg = "white")
