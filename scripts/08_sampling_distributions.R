# 08 - Sampling distribution of the sample mean
# Original lab: September 2021

nicotine <- read.table("data/nicotine.txt", header = TRUE, sep = ",")[[1]]
nicotine

# --- Population parameters --------------------------------------------------
mean(nicotine)
var(nicotine)

# --- Draw 30 random samples of size 5 ---------------------------------------
set.seed(2021)   # makes the results repeatable

sample_count <- 30
sample_size <- 5

samples <- c()
sample_names <- c()

for (i in 1:sample_count) {
  samples <- cbind(samples, sample(nicotine, sample_size))
  sample_names <- c(sample_names, paste("s", i))
}
colnames(samples) <- sample_names
samples

# --- Mean and variance of every sample (one sample per column) --------------
sample_means <- colMeans(samples)
sample_variances <- apply(samples, 2, var)

sample_means
sample_variances

# --- Compare the sample means with the population ---------------------------
# The mean of the sample means should be close to the population mean, while
# their variance should be much smaller than the population variance.
mean(nicotine)
mean(sample_means)

var(nicotine)
var(sample_means)
