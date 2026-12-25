# 07 - Exploratory analysis of the Forest Fires data set
# Original lab: August 2021

fires <- read.table("data/forest_fires.txt", header = TRUE, sep = ",")
class(fires)

# --- Structure: observations, variables and types ---------------------------
str(fires)

# --- Wind speed -------------------------------------------------------------
min(fires$wind)
max(fires$wind)
mean(fires$wind)
sd(fires$wind)
IQR(fires$wind)
boxplot(fires$wind, main = "Box Plot for Wind Speed",
        horizontal = TRUE, outline = TRUE, pch = 16)

# --- Temperature ------------------------------------------------------------
summary(fires$temp)
median(fires$temp)
mean(fires$temp)
mean(fires$temp[fires$month == "sep"])   # September only

# --- Observations by day and month ------------------------------------------
freq <- table(fires$day, fires$month)
freq

barplot(freq, beside = TRUE, main = "Records by Day and Month",
        xlab = "Month", ylab = "Frequency", legend = rownames(freq))
abline(h = 0)
