### MTH 210 HW1 ###

## Question 1 ## 

# Estimation of e by shuffling cards

n = 10 # no. of cards
cards = c(1:10) # designantion and correct order of cards
repeats = 1e7 # no of shufflings in total
derangements = 0
for (i in 1:repeats) {
  perm = sample(cards) # a permutation of cards
  count = 0
  for (j in 1:n) {
    # checking position of letters and increasing the count if satisfied
    if(perm[j] != cards[j]){
      count = count + 1
    }
  }
  # checking whether all cards are at a position other than their original positions
  if(count == n){
    derangements = derangements + 1
  }
}

# below formula will give an estimate of e
estimate = repeats/derangements
estimate

## Question 2 ##

# Estimation of pi by sphere

# consider a cube of side 1 unit in the positive quadrant of a 3D space
# insert a sphere in it with centre (0.5,0.5,0.5) and radius 0.5 units

total_points = 1e7
# generating random points (x,Y,Z)
X = runif(total_points, min = 0,max = 1)
Y = runif(total_points, min = 0,max = 1)
Z = runif(total_points, min = 0,max = 1)
U = c()
for (i in 1:total_points) {
  # checking distance from centre
  if((X[i] - 0.5)^2 + (Y[i] - 0.5)^2 + (Z[i] - 0.5)^2 < 0.25){
    U[i] = 1
  }
  else{
    U[i] = 0
  }
}

# below formula will give an estimate of pi
pi_estimate = 6*(sum(U)/total_points)
pi_estimate

## Question 3 ##

# Testing 100 observations from standard normal distribution whether random or not

# library for runs.test function
library(tseries)

set.seed(10)
data <- rnorm(100, mean = 0, sd = 1)  # Normal distribution with mean=0, sd=1
# changing data to binary
binary_data <- as.factor(ifelse(data > median(data), 1, 0))
# run test for checking randomness
result <- runs.test(binary_data, alternative = "two.sided")
print(result)





