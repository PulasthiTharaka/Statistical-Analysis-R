# 04 - Categorical data: factors, frequency tables and charts
# Original lab: August 2021

survey <- read.csv("data/accommodation.csv", header = TRUE)
class(survey)

# --- Rename columns and label the categories --------------------------------
names(survey) <- c("Age", "Gender", "Accommodation")

survey$Gender <- factor(survey$Gender, c(1, 2), c("Male", "Female"))
survey$Accommodation <- factor(
  survey$Accommodation, c(1, 2, 3),
  c("Stay At Home", "Boarded", "Lodging")
)
head(survey)

# --- One-way frequency tables -----------------------------------------------
gender_freq <- table(survey$Gender)
gender_freq

accommodation_freq <- table(survey$Accommodation)
accommodation_freq

# --- Bar and pie charts -----------------------------------------------------
barplot(gender_freq, main = "Bar Plot for Gender",
        xlab = "Gender", ylab = "Frequency")
abline(h = 0)

barplot(accommodation_freq, main = "Bar Plot for Accommodation",
        xlab = "Accommodation", ylab = "Frequency")
abline(h = 0)

pie(gender_freq, main = "Pie Chart for Gender")
pie(accommodation_freq, main = "Pie Chart for Accommodation")

# --- Distribution of age ----------------------------------------------------
hist(survey$Age, main = "Histogram for Age", xlab = "Age")
boxplot(survey$Age, main = "Box Plot for Age", horizontal = TRUE)

# --- Two-way frequency table ------------------------------------------------
gender_accommodation <- table(survey$Gender, survey$Accommodation)
gender_accommodation

barplot(gender_accommodation, beside = FALSE,
        main = "Stacked Bar Chart for Gender and Accommodation",
        xlab = "Accommodation", ylab = "Frequency",
        legend = rownames(gender_accommodation))
abline(h = 0)

barplot(gender_accommodation, beside = TRUE,
        main = "Grouped Bar Chart for Gender and Accommodation",
        xlab = "Accommodation", ylab = "Frequency",
        legend = rownames(gender_accommodation))
abline(h = 0)

# --- Side-by-side box plots -------------------------------------------------
boxplot(Age ~ Gender, data = survey, main = "Age by Gender",
        xlab = "Age", ylab = "Gender", horizontal = TRUE)
boxplot(Age ~ Accommodation, data = survey, main = "Age by Accommodation",
        xlab = "Age", ylab = "Accommodation", horizontal = TRUE)

# --- Mean age for each gender/accommodation combination ---------------------
xtabs(Age ~ Gender + Accommodation, data = survey) / gender_accommodation
