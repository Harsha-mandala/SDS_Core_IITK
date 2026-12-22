## Worksheet 5 ##

## Question 1 ##
attempts<-function(age)
{
  count <- 0
  remain <- age # age no. of candles remain in the beginning
  while(remain>0)
  {
    count<-count+1# randomly choose any number between 1 and remain
    blow_out <- sample(1:remain,size =1)
    remain <- remain- blow_out
  }
  return(count)
}
att_vec <- numeric(length =1e4)
for(i in 1:1e4)
{
  att_vec[i]<-attempts(25)
}

att_vec2 = replicate(1e4, attempts(25))

## Question 2,3 and 4 ##
library(rbenchmark)

benchmark({ att_vec <- numeric(length = 1e3)
  for(i in 1:1e3)
  {
    att_vec[i] <- attempts(25)
  }},
  {att_vec <- NULL
  for(i in 1:1e4)
  {
    att_vec <- c(att_vec, attempts(25))
  }},
  replicate(1e4, attempts(25)), replications = 20)

## Question 5 ##
n = 100
m = 400
mat = matrix(0, nrow = n, ncol = m)
for(i in 1:nrow(mat))
{
  for (j in 1:ncol(mat))
  {
    mat[i,j] = runif(1, min = 0, max = 1)
  }
}
colMeans(mat)
apply(mat, 2, mean)

benchmark(colMeans(mat), apply(mat, 2, mean), replications = 20)

x = runif(n = 1e7)
norm(x, "2")
sqrt

## Question 7 ##
num1 <- numeric(length = 1e3)
num2 <- numeric(length = 1e6)
mat1 <- matrix(runif(100*1000), nrow = 100, ncol = 10000)
mat2 <- matrix(0, nrow = 100, ncol = 10000)
arr <- array(0, dim = c(100,100,100))

object.size(num1)
object.size(num2)
object.size(mat1)
object.size(mat2)
object.size(arr)