# Load necessary libraries
library(sm)      # For bivariate density
library(ggplot2) # For visualization
library(kdensity)

# Load the dataset
chd_data <- read.csv("CHD.csv")

# Split the groups
group0 <- subset(chd_data, TenYearCHD == 0)
group1 <- subset(chd_data, TenYearCHD == 1)

# Variables of interest
vars <- c("totChol", "sysBP", "diaBP")

# Simple k-NN density function
knn_density <- function(x, data, k) {
  n <- length(data)
  dist <- sapply(x, function(val) sort(abs(val - data))[k])
  return(k / (2 * n * dist))
}

# Example for totChol (Group 1) with different k values
x_grid <- seq(min(chd_data$totChol, na.rm=T), max(chd_data$totChol, na.rm=T), length.out=200)
k_vals <- c(10, 30, 50)

plot(x_grid, knn_density(x_grid, group1$totChol, k=30), type="l", main="k-NN Density (totChol)")

# 1. Clear any existing plot settings
dev.off() 

# 2. Re-set the grid and reduce margins
# mar = c(bottom, left, top, right)
par(mfrow=c(2,2), mar=c(4, 4, 2, 1)) 

# 3. Run the loop for different kernels as per Lab Part A(ii) 
kernels <- c("gaussian", "rectangular", "triangular", "epanechnikov")

for(k in kernels) {
  plot(density(group1$totChol, kernel = k, na.rm=TRUE), 
       main=paste("Kernel:", k),
       cex.main=0.8) # Shrinks title text to fit better
}

# (B) Visual Comparison
ggplot(chd_data, aes(x=totChol, fill=as.factor(TenYearCHD))) +
  geom_density(alpha=0.5) +
  labs(title="Density Comparison: totChol", fill="CHD Risk")

# (C) Tail Probabilities (P(X > threshold))
thresholds <- c(200, 240, 280)
tail_probs <- sapply(thresholds, function(t) {
  p0 <- mean(group0$totChol > t, na.rm=TRUE)
  p1 <- mean(group1$totChol > t, na.rm=TRUE)
  c(Threshold = t, Group0 = p0, Group1 = p1)
})
print(t(tail_probs))

# (D) Bivariate Gaussian Kernel Estimate
library(sm)

# Extract data for Group 1 (or combined)
biv_data <- na.omit(group1[, c("sysBP", "diaBP")])

# Create Surface Plot
sm.density(biv_data, display="persp", 
           xlab="Systolic BP", ylab="Diastolic BP", zlab="Density",
           props=c(75, 50, 25), col="lightblue")