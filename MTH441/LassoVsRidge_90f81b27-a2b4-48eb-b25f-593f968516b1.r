# ======================================
# Ridge vs Lasso paths as constraint shrinks
# ======================================

# OLS estimate (2D for visualization)
beta_hat <- c(1, 2)

# Function: ridge solution for given t
ridge_solution <- function(t, beta_hat) {
  b <- beta_hat
  if (sum(b^2) <= t) return(b)  # constraint not active
  c_t <- sqrt(t / sum(b^2))
  c_t * b
}

# Function: lasso solution for given t
# We'll find lambda s.t. sum(|beta|)=t via binary search on lambda
lasso_solution <- function(t, beta_hat, tol = 1e-5) {
  soft_thresh <- function(b, lam) sign(b) * pmax(abs(b) - lam, 0)
  f <- function(lam) sum(abs(soft_thresh(beta_hat, lam))) - t
  # Binary search over lambda in [0, max|beta_hat|]
  lam_low <- 0; lam_high <- max(abs(beta_hat))
  for (i in 1:100) {
    lam_mid <- (lam_low + lam_high) / 2
    if (f(lam_mid) > 0) lam_low <- lam_mid else lam_high <- lam_mid
  }
  soft_thresh(beta_hat, lam_high)
}

# Grid for least squares contours
grid_lim <- 2.5
beta1 <- seq(-grid_lim, grid_lim, length = 200)
beta2 <- seq(-grid_lim, grid_lim, length = 200)
Z <- outer(beta1, beta2, function(b1, b2)
  (b1 - beta_hat[1])^2 + (b2 - beta_hat[2])^2)

# Plot LS contours
contour(beta1, beta2, Z, nlevels = 15, drawlabels = TRUE,
        xlab = expression(beta[1]), ylab = expression(beta[2]),
        main = "Ridge vs Lasso solutions as constraint shrinks")

# Draw constraint sets for reference (t=1)
theta <- seq(0, 2*pi, length = 200)
t0 <- 1
polygon(sqrt(t0)*cos(theta), sqrt(t0)*sin(theta),
        col = rgb(0.2,0.4,1,0.15), border = NA)
diamond_x <- c(-t0, 0, t0, 0)
diamond_y <- c(0, t0, 0, -t0)
polygon(diamond_x, diamond_y, col = rgb(1,0.3,0.3,0.15), border = NA)

# Mark OLS
points(beta_hat[1], beta_hat[2], pch=19, col="black")
text(beta_hat[1]+0.2, beta_hat[2], "OLS", col="black")

# Compute solutions over a sequence of t values
t_seq <- seq(2, .1, length = 12)

ridge_pts <- t(sapply(t_seq, ridge_solution, beta_hat = beta_hat))
lasso_pts <- t(sapply(sqrt(t_seq), lasso_solution, beta_hat = beta_hat))
for(i in 1:length(t_seq))
{
  Sys.sleep(1)
  # Plot LS contours
  contour(beta1, beta2, Z, nlevels = 15, drawlabels = TRUE,
          xlab = expression(beta[1]), ylab = expression(beta[2]),
          main = "Ridge vs Lasso solutions as constraint shrinks")
  
  abline(v = 0, h = 0, lty = 2, col = "orange")
  # Draw constraint sets for reference (t=1)
  theta <- seq(0, 2*pi, length = 200)
  t0 <- t_seq[i]
  polygon(sqrt(t0)*cos(theta), sqrt(t0)*sin(theta),
          col = rgb(0.2,0.4,1,0.15), border = NA)
  t0 <- sqrt(t0)
  diamond_x <- c(-t0, 0, t0, 0)
  diamond_y <- c(0, t0, 0, -t0)
  polygon(diamond_x, diamond_y, col = rgb(1,0.3,0.3,0.15), border = NA)
  
  # Mark OLS
  points(beta_hat[1], beta_hat[2], pch=19, col="black")
  text(beta_hat[1]+0.2, beta_hat[2], "OLS", col="black")
  
  # # Plot ridge and lasso solution paths
  # lines(ridge_pts[,1], ridge_pts[,2], col = "blue", lwd = 2)
  # lines(lasso_pts[,1], lasso_pts[,2], col = "red", lwd = 2)
  
  # Mark each t value point
  points(ridge_pts[1:i,1], ridge_pts[1:i,2], pch = 21, bg = "blue", col = "white")
  points(lasso_pts[1:i,1], lasso_pts[1:i,2], pch = 21, bg = "red", col = "white")
  
  # Legend
  legend("topright",
         legend = c("Ridge path", "Lasso path"),
         col = c("blue", "red"), lwd = 2, bty = "n")
}


# ======================================
# Ridge vs Lasso estimation for Boston
# ======================================
set.seed(12)
library(MASS)
library(glmnet)
data("Boston")
# Separate predictors (X) and response (y)  for Boston dataset
X <- Boston[, -which(names(Boston) == "medv")]
y <- Boston$medv
y <- scale(y, center = TRUE, scale = FALSE)  # Center y so ignoring intercept everywhere
# Center AND scale the predictor matrix X (create W)
X_scaled <- scale(X)

train <- sample(1:nrow(Boston), nrow(Boston)/2)
X.train <- X_scaled[train, ]
y.train <- y[train]
X.test <- X_scaled[-train, ]
y.test <- y[-train]


# Convert X_scaled to a data frame for the lm function
X.train <- as.data.frame(X.train)
X.test <- as.data.frame(X.test)

# OLS estimate
fit_b <- lm(y.train ~ . - 1, data = X.train)
beta_ols <- coef(fit_b)

# Ridge regression (alpha = 0)
fit_ridge <- glmnet(X_scaled, y, alpha = 0, lambda = 1, intercept = 0)
beta_ridge <- as.vector(coef(fit_ridge))[-1]  # Exclude intercept

# Lasso regression (alpha = 1)
fit_lasso <- glmnet(X_scaled, y, alpha = 1, lambda = 1, intercept = 0)
beta_lasso <- as.vector(coef(fit_lasso))[-1]  # Exclude intercept

# Compare coefficients
cbind(beta_ols, beta_ridge, beta_lasso)


# see prediction MSE as lambda varies
predict_ols <- predict(fit_b, newdata = X.test)
mse_pred_ols <- mean((y.test - predict_ols)^2)

fitted_ols <- predict(fit_b, newdata = X.train)
mse_fit_ols <- mean((y.train - fitted_ols)^2)

lam <- seq(0.001, 2, length = 100)
mse_pred_ridge <- rep(0, length(lam))
mse_fit_ridge <- rep(0, length(lam))
mse_pred_lasso <- rep(0, length(lam))
mse_fit_lasso <- rep(0, length(lam))


for(l in 1:length(lam))
{
  lambda <- lam[l]
  # Ridge regression (alpha = 0)
  fit_ridge <- glmnet(X.train, y.train, alpha = 0, lambda = lambda, intercept = 0)
  beta_ridge <- as.vector(coef(fit_ridge))[-1]  # Exclude intercept
  predict_ridge <- predict(fit_ridge, newx = as.matrix(X.test))
  
  mse_pred_ridge[l] <- mean((y.test - predict_ridge)^2)
  
  fitted_ridge <- predict(fit_ridge, newx = as.matrix(X.train))
  mse_fit_ridge[l] <- mean((y.train - fitted_ridge)^2)
  
  # Lasso regression (alpha = 1)
  fit_lasso <- glmnet(X.train, y.train, alpha = 1, lambda = lambda, intercept = 0)
  beta_lasso <- as.vector(coef(fit_lasso))[-1]  # Exclude intercept
  predict_lasso <- predict(fit_lasso, newx = as.matrix(X.test))
  
  mse_pred_lasso[l] <- mean((y.test - predict_lasso)^2)
  
  fitted_lasso <- predict(fit_lasso, newx = as.matrix(X.train))
  mse_fit_lasso[l] <- mean((y.train - fitted_lasso)^2)
}
plot(lam, mse_pred_ridge, type = "l", col = "blue", lwd = 2,
     xlab = expression(lambda), ylab = "MSE",
     main = "Ridge vs Lasso MSE as penalty increases", 
     ylim = c(min(c(mse_pred_ridge, mse_pred_lasso, mse_pred_ols)), max(c(mse_pred_ridge, mse_pred_lasso, mse_pred_ols))))
lines(lam, mse_pred_lasso, col = "red", lwd = 2)
abline(h = mse_pred_ols, col = "black", lty = 2)
legend("topright",
       legend = c("Ridge", "Lasso", "OLS"),
       col = c("blue", "red", "black"), lwd = 2, lty = c(1,1,2), bty = "n")


plot(lam, mse_fit_ridge, type = "l", col = "blue", lwd = 2,
     xlab = expression(lambda), ylab = "MSE",
     main = "Ridge vs Lasso MSE as penalty increases", 
     ylim = c(min(c(mse_fit_ridge, mse_fit_lasso, mse_fit_ols)), max(c(mse_fit_ridge, mse_fit_lasso, mse_fit_ols))))
lines(lam, mse_fit_lasso, col = "red", lwd = 2)
abline(h = mse_fit_ols, col = "black", lty = 2)
legend("topright",
       legend = c("Ridge", "Lasso", "OLS"),
       col = c("blue", "red", "black"), lwd = 2, lty = c(1,1,2), bty = "n")
