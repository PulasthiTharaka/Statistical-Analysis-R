# 09 - Correlation, simple linear regression and ANOVA
# Original lab: November 2021
# x = drying period (hours), y = solids removed (grams)

drying <- read.table("data/drying_period.txt", header = TRUE)
head(drying)

# --- Scatter plot -----------------------------------------------------------
plot(drying$x, drying$y,
     main = "Solids Removed vs Drying Period",
     xlab = "Drying period (hours)", ylab = "Solids removed (grams)", pch = 16)

# --- Correlation ------------------------------------------------------------
cor(drying$x, drying$y)
cor.test(drying$x, drying$y)

# --- Least-squares regression line ------------------------------------------
model <- lm(y ~ x, data = drying)
model
summary(model)
abline(model)

# --- ANOVA: is the slope different from zero? -------------------------------
anova(model)
