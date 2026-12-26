# Makes a FAKE survey with the same columns as the real one, so anyone can check that the code runs.
# The answers are random. Don't read anything into the results.
set.seed(320)
n <- 500
pid7 <- sample(1:9, n, replace = TRUE, prob = c(.38, .14, .11, .13, .06, .06, .09, .02, .01))
gender <- sample(1:2, n, replace = TRUE, prob = c(.47, .53))
Question16 <- sample(c(1:4, 9), n, replace = TRUE, prob = c(.55, .20, .16, .06, .03))
chance <- plogis(-2 + 0.3 * pmin(Question16, 4) + 0.3 * pmin(pid7, 7))
Question2 <- ifelse(runif(n) < chance, 2, sample(c(1, 3, 4, 9), n, replace = TRUE, prob = c(.85, .03, .10, .02)))
write.csv(data.frame(Question2, Question16, pid7, gender), "data/practice_data.csv", row.names = FALSE)
cat("Saved data/practice_data.csv (fake data)\n")
