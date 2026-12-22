####################################
## Solutions for Worksheet 17
####################################

library(Rcpp)
library(rbenchmark)

### Problem 1

# In R
EucR <- function(x, y)
{
  rtn <- sqrt(sum( (x-y)^2 )) 
  return(rtn)
}

# In C++ using Rcpp
cppFunction('double EucC(NumericVector x, NumericVector y) {
  double track = 0;
  int n = x.size();
  
  for(int i = 0; i < n; i++){
    track = track + pow( (x[i] - y[i]), 2);
  }
  track = sqrt(track);
  return track;
}
')

# EucC is much faster
x <- runif(1e4)
y <- runif(1e4)
benchmark(EucR(x, y), EucC(x, y))


## Problem 2
func <- function(vec)
{
  n <- length(vec)
  # for tracking sum and log
  sum.log <- 0
  log.of.vec <- numeric(length(n))
  # calculating logs and sum for each element
  for(i in 1:n)
  {
    log.of.vec[i] <- log(vec[i])
    sum.log <- sum.log + log.of.vec[i]
  }
  # fraction
  frac <- log.of.vec/sum.log
  return(frac)
}

# R function
funcR <- function(vec)
{
  temp <- log(vec)
  return(temp/sum(temp))
}

# Cpp function
cppFunction('NumericVector funcC(NumericVector x) {
  double track = 0;
  int n = x.size();
  NumericVector logx = x;
  NumericVector rtn = x;
  
  for(int i = 0; i < n; i++)
  {
    logx[i] = log(x[i]);
    track = track + logx[i];
  }
  for(int j = 0; j < n; j++)
  {
    rtn[j] = logx[j]/track;
  }
  return rtn;
}
')

vec <- 1:10
all.equal(funcR(vec), funcC(vec))  # they are equal
vec <- 1:1e5
benchmark(func(vec), funcR(vec), funcC(vec))

# C++ is fastest!

## Problem 3
x <- matrix(1:10, ncol = 2, nrow = 5)
y <- matrix(seq(2, 20, by = 2), ncol = 2, nrow = 5)

cppFunction('NumericMatrix addC(NumericMatrix x, NumericMatrix y) {
  // Assuming matrices are compatible
  int n = x.nrow();
  int m = y.ncol();
  
  NumericMatrix out(n,m);
  
  for(int i = 0; i < n; i++)
  {
    for(int j = 0; j < m; j++)
    {
      out(i,j) = x(i,j) + y(i,j); // use (i,j) not [i,j] for matrices
    }
  }
  return out;
}')

addC(x,y)


## Problem 4

cppFunction('
  NumericVector colSumsC(NumericMatrix x) {
  // Assuming matrices are compatible
  int n = x.nrow();
  int m = x.ncol();
  
  NumericVector out(m);
  
  for(int j = 0; j < m; j++){
    for(int i = 0; i < n; i++){
      out[j] = out[j] + x(i,j);
    }
  }
  return out;
}
')

all.equal(colSumsC(x), colSums(x))

# Making a large matrix
x <- matrix(runif(1:1e6), ncol = 1e3, nrow = 1e3)

# R is a little faster
# This is because colSums() in R is written in C/Fortran
# as it is.
benchmark(colSums(x), colSumsC(x))


## Problem 5

cppFunction('
  LogicalVector posC(NumericVector x) {
  // Assuming matrices are compatible
  int n = x.size();
  
 LogicalVector out(n);
  for(int i = 0; i < n; i++){
    out[i] = x[i] > 0;
  }
  return out;
}
')
posC(c(-4,3,-6, 7))


## Problem 6

#older functions
rho_mat_1 <- function(n, rho = .50)
{
  mat <- matrix(0, nrow = n, ncol = n)
  for(i in 1:n)
  {
    for(j in 1:n)
    {
      mat[i,j] <- rho^(abs(i-j))
    }
  }
} 

rho_mat_2 <- function(n, rho = .50)
{
  mat <- matrix(rho, nrow = n, ncol = n)
  mat <- mat^(abs(col(mat) - row(mat)))
  return(mat)
} 

cppFunction('
  NumericMatrix rhoMatC(int n, double rho) {
  // Assuming matrices are compatible
  NumericMatrix out(n,n);
  
  for(int i = 0; i < n; i++){
    for(int j = 0; j < n; j++){
      out(i,j) = pow(rho, abs(i-j)); // use (i,j) not [i,j] for matrices
    }
  }
  return out;
}

')

# checking if function is correct
all.equal(rho_mat_2(n = 100, rho = .50), rhoMatC(100, rho = .50))

# benchmarking for largish matrices
# C++ function is ~3 times faster than the fast R function
benchmark(rho_mat_1(n = 500, rho = .50), 
          rho_mat_2(n = 500, rho = .50),
          rhoMatC(n = 500, rho = .50), replications = 20)

