# 01 - R basics: arithmetic, comparisons, assignment and vectors
# Original lab: July 2021

# --- Arithmetic -------------------------------------------------------------
2 + 4
785 / 2
print(100:150)

2 + 5 / 4^2
4**3        # same as 4^3
9 %% 4      # remainder
9 %/% 4     # integer division

# --- Getting help and packages ----------------------------------------------
# ?solve
# help("data.frame")
# install.packages("ggplot2")

# --- Comparisons and logical operators --------------------------------------
x <- 3
y <- -3

isTRUE(x == y)
isTRUE(x > y)
isTRUE(x <= y)
isTRUE(x == 6)
isTRUE(x != y)
isTRUE(x < 6 & y > 0)
isTRUE(x < 6 & y < 0)
isTRUE(x < 6 | y > 0)
isTRUE(x > 6 | y > 0)

# --- Assignment -------------------------------------------------------------
a = 5
a <- 5
a <<- 5     # assigns in the enclosing/global environment

# --- Vectors and classes ----------------------------------------------------
w <- c(1, 2, 3, 4, 5)
e <- c(10, 20, 30, 40, 50)
r <- c("A", "B", "C")

w
e
r

class(w)
class(e)
class(r)

objects()
getwd()
