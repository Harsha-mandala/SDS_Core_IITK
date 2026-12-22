
########################################
## Solution to Assingment 6
########################################

load("assign6.Rdata")

# simplifying the math, we get the following
MY.prob_vec <- 1/(1 + exp(x_vec^2/2 - y_vec^2/2))