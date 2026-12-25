# 03 - Variable scope, data export, sequences and random sampling
# Original lab: August 2021

# --- Scope: a function changes its own copy of h, not the global one --------
h <- 1

add_scoped <- function(r) {
  h <- h + 1
  r <- r + h
  print(r)
}
add_scoped(2)
h   # still 1

# --- Export a data frame ----------------------------------------------------
dir.create("output", showWarnings = FALSE)

measurements <- data.frame(
  height = c(12, 23, 56),
  weight = c(100, 150, 80)
)
measurements

write.table(measurements, file = "output/information.txt", sep = ",")
write.csv(measurements, file = "output/information.csv")

# --- Sequences --------------------------------------------------------------
1:10
seq(1, 10, 1)
seq(1, 10, 2)

a <- seq(2, 10, 2)
a[3]
a[4]

b <- seq(1, 100, 2)
b[20]

# --- Random sampling --------------------------------------------------------
set.seed(2021)   # makes the results repeatable

sample(1:3)
sample(1:10)

sample(1:3, size = 3, replace = FALSE)
sample(1:3, size = 3, replace = TRUE)
sample(1:3, size = 5, replace = TRUE)

sample(c(2, 4, 8, 7, 9, 6, 3, 8), size = 5, replace = FALSE)
sample(c(2, 4, 8, 7, 9, 6, 3, 8), size = 5, replace = TRUE)

# Unequal probabilities
sample(1:2, size = 10, prob = c(0.3, 0.7), replace = TRUE)
sample(1:2, size = 10, prob = c(1, 3), replace = TRUE)
sample(1:5, size = 10, prob = c(0.1, 0.1, 0.1, 0.1, 0.6), replace = TRUE)
sample(1:5, size = 10, prob = c(0.1, 0.2, 0.3, 0.1, 0.3), replace = TRUE)

# --- Decisions based on a random draw ---------------------------------------
y <- sample(1:10, size = 1)
if (y <= 5) {
  print("Y is 5 or less")
} else {
  print("Y is greater than 5")
}

draw <- sample(-5:8, size = 1)
if (draw < 0) {
  print("Negative")
} else if (draw > 0) {
  print("Positive")
} else {
  print("Zero")
}
