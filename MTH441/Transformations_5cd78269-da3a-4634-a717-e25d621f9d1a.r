#########################################
## Model fitting is an art
#########################################
library(MASS)  # boxcox transofrmations

##### First dataset
data(airquality)

# plot data
plot(airquality)

# just fit a full model
full <- lm(Ozone ~ ., data = airquality)
summary(full)
plot(full)

# Boxcox transform
boxcox(full)
# lambda = 0 is close enough, we can try log transform

log.full <- lm(log(Ozone) ~ ., data = airquality)
summary(log.full)
plot(log.full)

# we see some improvement


###### Second dataset
data(Boston)

# Lots going on here
plot(Boston)

# Let's first fit a full model
full <- lm(medv ~ ., data = Boston)
summary(full)
plot(full)

# qq plot indicates a skew in y. Let's see box-cox transformation
boxcox(full)  # very close to 0

# let's then try a log transformation
log.full <- lm( log(medv) ~ ., data = Boston)
summary(log.full)
plot(log.full) # look a bit better, but some thick tails

boxcox(log.full)

# plots of marginal covariates
alt_data <- Boston
alt_data$medv <- log(Boston$medv)
plot(alt_data)



# transforming variables
log.full.tra <- lm( log(medv) ~ crim + I(crim^2) + zn + indus + chas + 
                  nox + rm + age + I(age^2) + dis + I(dis^2) + 
                  log(rad) + log(tax) + lstat + I(lstat^2), data = Boston)
summary(log.full.tra)
plot(log.full.tra)
