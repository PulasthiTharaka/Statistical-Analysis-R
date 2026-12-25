# 06 - Grouped data: histograms, frequency polygons and ogives
# Original lab: August 2021

companies <- read.table("data/shareholders.txt", header = TRUE, sep = ",")
names(companies) <- c("Company", "Shareholders")   # shareholders in thousands
head(companies)

# --- Default histogram ------------------------------------------------------
hist(companies$Shareholders, main = "Histogram for Number of Shareholders",
     xlab = "Shareholders (thousands)")

# --- Seven equal classes between 130 and 270 --------------------------------
histogram <- hist(companies$Shareholders,
                  main = "Histogram for Number of Shareholders",
                  xlab = "Shareholders (thousands)",
                  breaks = seq(130, 270, length = 8), right = FALSE)

breaks <- round(histogram$breaks)
freq <- histogram$counts
mids <- histogram$mids

# Frequency polygon drawn on top of the histogram
lines(mids, freq)

# --- Frequency distribution table -------------------------------------------
classes <- c()
for (i in seq_along(freq)) {
  classes[i] <- paste0("[", breaks[i], ",", breaks[i + 1], ")")
}
cbind(classes = classes, frequency = freq)

# --- Frequency polygon on its own: line, points, then both ------------------
for (plot_type in c("l", "p", "o")) {
  plot(mids, freq, type = plot_type, main = "Frequency Polygon",
       xlab = "Shareholders (thousands)", ylab = "Frequency",
       ylim = c(0, max(freq)))
}

# --- Cumulative frequency (ogive) -------------------------------------------
cumulative <- c(0, cumsum(freq))

plot(breaks, cumulative, type = "o", main = "Cumulative Frequency Plot",
     xlab = "Shareholders (thousands)", ylab = "Cumulative Frequency")

cbind(upper = breaks, cumulative = cumulative)
