
#######################################
### Solutions to Worksheet 19
#######################################

## Problem 1
dat <- read.csv("auto-mpg.csv")
head(dat)

cor(dat$mpg, dat$acceleration)

# we can conclude that there is likely mild
# positive correlation between mpg and acceleration


## Problems 2 

# as acceleration increases, mpg increases
# does this agree with your understanding of cars?
plot(dat$acceleration, dat$mpg, pch = 16,
     xlab = "Acceleration", ylab = "Miles Per Gallon")
abline(lm(dat$mpg ~ dat$acceleration))


## Problem 3
plot(dat$acceleration, dat$mpg, pch = 16,
     col = dat$cylinders,
     xlab = "Acceleration", ylab = "Miles Per Gallon")

# adding individual correlation lines
for(i in unique(dat$cylinders))
{
  foo <- subset(dat, dat$cylinders == i)
  abline(lm(foo$mpg ~ foo$acceleration), col = i)
}
legend("topleft", col = unique(dat$cylinders), 
       legend = unique(dat$cylinders), pch = 16,
       title = "Cylinders")

# now we may conclude that based on the kind of cylinder,
# the behavior between mpg and acceleration may be quite different

## Problem 5
head(iris)

# looking at all data
plot(iris, col = iris$Species)

# looks like sepal length and sepal width might have Simpson's paradox
plot(iris$Sepal.Length, iris$Sepal.Width, 
     xlab = "Sepal Length", ylab = "Sepal Width",
     pch = 16)
abline(lm(iris$Sepal.Width ~ iris$Sepal.Length))


# Simpson's paradox here
plot(iris$Sepal.Length, iris$Sepal.Width, 
     xlab = "Sepal Length", ylab = "Sepal Width",
     pch = 16, col = iris$Species)

for(i in 1:length(levels(iris$Species)))
{
  level <- levels(iris$Species)[i]
  foo <- subset(iris, iris$Species == level)
  abline(lm(foo$Sepal.Width ~ foo$Sepal.Length), col = i)
}


### Problem 6
dat <- read.csv("fire-dat.csv")
cor(dat$firefight, dat$injured)  # highly positively correlated
plot(dat$firefight, dat$injured, xlab = "Fire fighters", ylab = "Injured")
# looks like as firefighters increases, injuries increases!!


### Problem 7
dat <- read.csv("fire-intense.csv")
cor(dat) # highly positively correlated everywhere
plot(dat)

# clearly intensity is a confounding variable here.






