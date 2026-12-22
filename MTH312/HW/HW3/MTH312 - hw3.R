library(ddalpha)
library(MASS)
library(MVN)

# 1. Load a real multivariate dataset
data(iris)
X <- as.matrix(iris[, 1:4])   # Use only numeric variables

n <- nrow(X)
p <- ncol(X)

# 2. Compute Mahalanobis Depth of original data
depth_original <- depth.Mahalanobis(X, X)

# 3. Generate Multivariate Normal Data with same mean & covariance
mu_hat <- colMeans(X)
Sigma_hat <- cov(X)

X_normal <- mvrnorm(n = n, mu = mu_hat, Sigma = Sigma_hat)

# 4. Compute Mahalanobis Depth for simulated normal data
depth_normal <- depth.Mahalanobis(X_normal, X)

# 5. Plot depth comparison
par(mfrow = c(1,2))

hist(depth_original, 
     main = "Depth: Original Data",
     col = "skyblue",
     xlab = "Mahalanobis Depth")

hist(depth_normal, 
     main = "Depth: Simulated Normal Data",
     col = "lightgreen",
     xlab = "Mahalanobis Depth")

# 6. Depth-based QQ Plot
qqplot(sort(depth_normal), sort(depth_original),
       main = "Depth-based QQ Plot",
       xlab = "Normal Depth",
       ylab = "Original Depth")
abline(0,1,col="red")

# 7. Optional: Formal MVN Test
mvn_result <- MVN::mvn(data = X, mvn_test = "hz")
mvn_result$multivariate_normality
