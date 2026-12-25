# 02 - Control flow, file import/export and user-defined functions
# Original lab: August 2021

# --- if / else if / else ----------------------------------------------------
describe_sign <- function(x) {
  if (x > 0) {
    print("Positive Value")
  } else if (x < 0) {
    print("Negative Value")
  } else {
    print("Zero Value")
  }
}

describe_sign(6)
describe_sign(-5)
describe_sign(0)

# --- Loops ------------------------------------------------------------------
i <- 1
while (i < 6) {
  print(i)
  i <- i + 1
}

for (i in 1:10) {
  print(i)
}

# --- Import -----------------------------------------------------------------
people <- read.table("data/people.txt", header = TRUE, sep = ",")
people

# header = FALSE treats the column names as an ordinary row
people_no_header <- read.table("data/people.txt", header = FALSE, sep = ",")
people_no_header

accommodation <- read.csv("data/accommodation.csv", header = TRUE)
head(accommodation)

# --- Export -----------------------------------------------------------------
dir.create("output", showWarnings = FALSE)

marks_of_maths <- data.frame(
  Name  = c("Student A", "Student B", "Student C"),
  Marks = c(98, 55, 99)
)
marks_of_maths

write.table(marks_of_maths, file = "output/student.txt")
write.csv(marks_of_maths, file = "output/student.csv")

# --- Functions --------------------------------------------------------------
add <- function(a, b) {
  a + b
}
add(8, 10)

# Q1: roots of a*x^2 + b*x + c = 0
quad_roots <- function(a, b, c) {
  discriminant <- sqrt(b^2 - 4 * a * c)
  x1 <- (-b - discriminant) / (2 * a)
  x2 <- (-b + discriminant) / (2 * a)
  print(x1)
  print(x2)
}
quad_roots(5, 10, -2)

# Q2: vector indexing inside an expression
x <- c(1, 2, 3)
x[1] / x[2]^3 - 1 + 2 * x[3] - x[2 - 1]

# Q3: vectorised maths
log(x)
exp(x)

# Q4: how many values are divisible by 3?
values <- 1:20
values %% 3 == 0
sum(values %% 3 == 0)

# Q5: positions of the largest and smallest values
which.max(values)
which.min(values)

# Q6: maximum of a vector using a loop
y <- c(1, 2, 3, 4, 5, 6, 7, 8, 9)
largest <- y[1]
for (value in y) {
  if (value > largest) {
    largest <- value
  }
}
print(largest)

# Q7: the built-in equivalent
which.max(y)

# Q8: compound interest - amount owed at the end of each year
money_owed <- function(p, r, n) {
  for (i in 1:n) {
    print(p * (1 + (r / 100))^i)
  }
}
money_owed(5000, 11.5, 15)
