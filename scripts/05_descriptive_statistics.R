# 05 - Descriptive statistics, mode and outlier detection
# Original lab: August 2021
# Baseball teams, 1998: X1 = attendance, X2 = team salary,
# X3 = years since the team has owned its stadium

teams <- read.table("data/baseball_teams.txt", header = TRUE, sep = " ")
head(teams)
class(teams)

# --- Box plots --------------------------------------------------------------
boxplot(teams$X1, main = "Box Plot for Team Attendance",
        outline = TRUE, outpch = 8, horizontal = TRUE)
boxplot(teams$X2, main = "Box Plot for Team Salary",
        outline = TRUE, outpch = 8, horizontal = TRUE)
boxplot(teams$X3, main = "Box Plot for Years",
        outline = TRUE, outpch = 8, horizontal = TRUE)

# --- Histograms -------------------------------------------------------------
hist(teams$X1, ylab = "Frequency", xlab = "Attendance", main = "Histogram for X1")
hist(teams$X2, ylab = "Frequency", xlab = "Salary", main = "Histogram for X2")
hist(teams$X3, ylab = "Frequency", xlab = "Years", main = "Histogram for X3")

# --- Stem-and-leaf plots ----------------------------------------------------
stem(teams$X1)
stem(teams$X2)
stem(teams$X3)

# --- Centre and spread ------------------------------------------------------
variables <- teams[, c("X1", "X2", "X3")]

sapply(variables, mean)
sapply(variables, median)
sapply(variables, sd)
sapply(variables, IQR)
summary(variables)

quantile(teams$X1)
quantile(teams$X1)[2]   # first quartile
quantile(teams$X1)[4]   # third quartile

# --- Mode -------------------------------------------------------------------
get_mode <- function(y) {
  counts <- table(y)
  names(counts[counts == max(counts)])
}

get_mode(teams$X3)
table(teams$X3)

# --- Outliers by the 1.5 * IQR rule -----------------------------------------
get_outliers <- function(z) {
  q1 <- quantile(z)[2]
  q3 <- quantile(z)[4]
  iqr <- q3 - q1

  upper <- q3 + 1.5 * iqr
  lower <- q1 - 1.5 * iqr

  print(paste("Upper Bound =", upper))
  print(paste("Lower Bound =", lower))
  print(paste("Outliers =", paste(sort(z[z < lower | z > upper]), collapse = ",")))
}

get_outliers(teams$X1)
get_outliers(teams$X2)
get_outliers(teams$X3)
