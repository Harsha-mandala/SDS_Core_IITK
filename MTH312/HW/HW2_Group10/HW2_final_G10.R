library(MASS)
library(quantreg)
library(ggplot2)
library(dplyr)

data(Boston)
head(Boston)

##Question 1
# Exploratory Data Analysis

## Scatter Plot

ggplot(Boston, aes(lstat, medv)) +
  geom_point(alpha = 0.5, color = "steelblue") +
  labs(title = "Scatter Plot of House Price vs lstat",
       x = "Lower Status Population (%)",
       y = "Median Value ($1000s)") +
  theme_minimal()

lm_fit <- lm(medv ~ lstat + rm, data = Boston)
summary(lm_fit)


taus <- c(0.1, 0.25, 0.5, 0.75, 0.9)
rq_fit <- rq(medv ~ lstat + rm, data = Boston, tau = taus)

summary(rq_fit)

lstat_grid <- seq(min(Boston$lstat), max(Boston$lstat), length.out = 200)
rm_med <- median(Boston$rm)
newdata <- data.frame(lstat = lstat_grid, rm = rm_med)

# Predict values
pred_lm  <- predict(lm_fit, newdata)
pred_q10 <- predict(rq(medv ~ lstat + rm, Boston, tau=0.1), newdata)
pred_q25 <- predict(rq(medv ~ lstat + rm, Boston, tau = 0.25), newdata)
pred_q50 <- predict(rq(medv ~ lstat + rm, Boston, tau=0.5), newdata)
pred_q75 <- predict(rq(medv ~ lstat + rm, Boston, tau = 0.75), newdata)
pred_q90 <- predict(rq(medv ~ lstat + rm, Boston, tau=0.9), newdata)


# Diagram: OLS vs Quantile Regression Lines


plot_df <- data.frame(
  lstat = lstat_grid,
  OLS = pred_lm,      
  Tau_0.1 = pred_q10,
  Tau_0.25= pred_q25,
  Tau_0.5 = pred_q50,
  Tau_0.75= pred_q75,
  Tau_0.9 = pred_q90
)

ggplot(Boston, aes(lstat, medv)) +
  geom_point(alpha = 0.2) +
  
  geom_line(data = plot_df, aes(lstat, OLS, color = "OLS"), size = 1) +
  geom_line(data = plot_df, aes(lstat, Tau_0.1, color = "Q 0.1"), linetype = "dashed") +
  geom_line(data = plot_df, aes(lstat, Tau_0.25, color = "Q 0.25"), linetype = "dashed") +
  geom_line(data = plot_df, aes(lstat, Tau_0.5, color = "Q 0.5"), linetype = "dotted") +
  geom_line(data = plot_df, aes(lstat, Tau_0.75, color = "Q 0.75"), linetype = "dashed") +
  geom_line(data = plot_df, aes(lstat, Tau_0.9, color = "Q 0.9"), linetype = "dotdash") +
  
  scale_color_manual(values = c(
    "OLS"   = "red",
    "Q 0.1" = "blue",
    "Q 0.25"= "orange",
    "Q 0.5" = "darkgreen",
    "Q 0.75"= "brown",
    "Q 0.9" = "purple"
  )) +
  
  labs(title = "OLS and Quantile Regression Lines",
       subtitle = "Effect of lstat while holding rm constant",
       x = "lstat", 
       y = "medv", 
       color = "Models") +
  theme_minimal()


# Setting a seed for reproducibility
set.seed(2001) 

# Fitting the model with bootstrap standard errors
fit_boot <- summary(rq(medv ~ lstat + rm, data = Boston, tau = c(0.1, 0.25, 0.5, 0.75, 0.9)), 
                    se = "boot", R = 1000)

fit_boot




##############################################################################################

##q2



data("mcycle")
head(mcycle)

# Scatter plot
ggplot(mcycle, aes(x = times, y = accel)) +
  geom_point() +
  labs(
    title = "Scatter Plot of Acceleration vs Time",
    x = "Time",
    y = "Acceleration"
  ) +
  theme_minimal()

library(np)

fit_kernel <- npreg(accel ~ times, data = mcycle)
summary(fit_kernel)
plot(fit_kernel)
points(mcycle$times, mcycle$accel, col = "black")

# Load necessary libraries
library(MASS)      # For the mcycle data
library(quantreg)  # For quantile regression



# Define the quantiles to plot
taus <- c(0.10, 0.25, 0.50, 0.75, 0.90)

# This fits a smoothing spline for each quantile
rq_0.1  <- rqss(accel ~ qss(times, lambda=5), data = mcycle, tau = 0.1)
rq_0.25 <- rqss(accel ~ qss(times, lambda=5), data = mcycle, tau = 0.25)
rq_0.5  <- rqss(accel ~ qss(times, lambda=5), data = mcycle, tau = 0.5)
rq_0.75  <- rqss(accel ~ qss(times, lambda=5), data = mcycle, tau = 0.75)
rq_0.9  <- rqss(accel ~ qss(times, lambda=5), data = mcycle, tau = 0.9)

summary(rq_0.1)
summary(rq_0.25)
summary(rq_0.5)
summary(rq_0.75)
summary(rq_0.9)

# Create prediction grid
plot_df <- data.frame(times = seq(min(mcycle$times),
                                  max(mcycle$times),
                                  length.out = 200))

# Add predictions

plot_df$Tau_0.1 <- predict(rq_0.1,  plot_df)
plot_df$Tau_0.25<- predict(rq_0.25, plot_df)
plot_df$Tau_0.5 <- predict(rq_0.5,  plot_df)
plot_df$Tau_0.75<- predict(rq_0.75, plot_df)
plot_df$Tau_0.9 <- predict(rq_0.9,  plot_df)

# Plot
ggplot(mcycle, aes(times, accel)) +
  geom_point(alpha = 0.4) +
  
  geom_line(data = plot_df, aes(times, Tau_0.1, color = "Q 0.1"), linetype = "longdash") +
  geom_line(data = plot_df, aes(times, Tau_0.25, color = "Q 0.25"), linetype = "longdash") +
  geom_line(data = plot_df, aes(times, Tau_0.5, color = "Q 0.5"), linetype = "longdash") +
  geom_line(data = plot_df, aes(times, Tau_0.75, color = "Q 0.75"), linetype = "longdash") +
  geom_line(data = plot_df, aes(times, Tau_0.9, color = "Q 0.9"), linetype = "longdash") +
  
  scale_color_manual(values = c(
    "Q 0.1" = "blue",
    "Q 0.25" = "orange",
    "Q 0.5" = "darkgreen",
    "Q 0.75" = "brown",
    "Q 0.9" = "purple"
  )) +
  
  labs(title = " Quantile Regression Lines",
       x = "Time",
       y = "Acceleration",
       color = "Models") +
  
  theme_minimal()

## Standard Errors via Bootstrapping

#To obtain valid inference in the presence of heteroscedasticity, we use the bootstrap method (specifically the "xy-bootstrap") 
#to estimate the standard errors of the quantile regression coefficients.

# Setting a seed for reproducibility
set.seed(2001)

# Fit quantile regression with bootstrap standard errors
fit_boot <- summary(
  rqss(accel ~ times, 
     data = mcycle, 
     tau = c(0.1, 0.25, 0.5, 0.75, 0.9)),
  se = "boot", 
  R = 1000
)

fit_boot


###############################################################


library(MASS)
library(ddalpha)


#Symmetric case
set.seed(123)
n <- 500

# ----------------------------
# Symmetric Data
# ----------------------------
mu <- c(0,0)
Sigma <- matrix(c(1,0.5,
                  0.5,1),2)

X_sym <- mvrnorm(n, mu, Sigma)

plot(X_sym,
     main="Symmetric Bivariate Data",
     xlab="X1", ylab="X2",
     pch=16,
     col=rgb(0,0,1,0.4))

depth.contours(X_sym,
               prob = c(0.5,0.75,0.9),
               depth = "halfspace",
               col = c("darkgreen","orange","red"),
               lwd = 2)

legend("bottomright",
       legend = c("50%","75%","90%"),
       col = c("darkgreen","orange","red"),
       lwd = 2,
       bty = "n")


# ----------------------------
# Asymmetric Data
# ----------------------------
X1 <- rnorm(n)
X2 <- 0.5*X1^2 + rnorm(n)
X_asym <- cbind(X1,X2)

plot(X_asym,
     main="Asymmetric Bivariate Data",
     xlab="X1", ylab="X2",
     pch=16,
     col=rgb(0.7,0,0,0.4))

depth.contours(X_asym,
               depth = "halfspace",
               prob = c(0.5,0.75,0.9),
               col = c("darkgreen","orange","red"),
               lwd = 2)

legend("topright",
       legend = c("50%","75%","90%"),
       col = c("darkgreen","orange","red"),
       lwd = 2,
       bty = "n")



