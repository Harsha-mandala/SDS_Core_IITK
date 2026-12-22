##worksheet 3
#question 1a
c = rbinom(n = 1000, size = 1, prob = 0.5)
numb = 0
for(i in 1:1000)
{
  if(c[i] == 1)
  {
    numb = numb + 1
  }
}
prop_of_heads = numb

#question 1a 2nd sol
c = rbinom(n = 1000, size = 1, prob = 0.5)
numb = sum(c)
prop_of_heads = numb

#question 1b
tosses = rbinom(n = 1000, size = 1, prob = 0.3)
numb = sum(tosses)
prop_of_heads = numb

#question 2a
#we can assign numbers to colours and I gave red = 1,green = 2,blue = 3
outcome = sample(x = 1:3, size = 1, prob = c(3/7 , 2/7, 2/7))
if(outcome == 1)
{
  paste("Red")
}
if(outcome == 2)
{
  paste("Green")
}
if(outcome == 3)
{
  paste("Blue")
}

#question 2a 2nd sol
#we can assign numbers to colours and I gave red = 1,green = 2,blue = 3
sample(x = c("red", "green", "blue"), size = 1, prob = c(3, 2, 2))

#question 2b
A <- matrix(c(3, 1, -2, 4, 5, 3, -1, 2, -2), nrow = 3, ncol = 3)
norm = function(A)
{
  answer = sqrt(A[1,n]^2 + A[2,n]^2 + A[3,n]^2)
}

#question 2b 2nd sol
A <- matrix(c(3, 1, -2, 4, 5, 3, -1, 2, -2), nrow = 3, ncol = 3)
probs = numeric(length = ncol(A))

for(i in 1:ncol(A))
{
  Ai = A[ ,i]
  probs[i] = sqrt(Ai^2)
}

probs = probs/sum(probs)

choose_column = sample(x = 1:ncol(A), size = 1, prob = probs)
choose_column

#question 2c
runif(n = 1, min = 0, max = 5)

#question 3a
exceed <- function()
{
  count <- 0
  summation = 0
  while(summation <= 1)
  {
    number = runif(n = 1, min = 0, max = 1)
    summation = summation + number
    count = count + 1
  }
  return(count)
}

#question 3b
exceed <- function()
{
  count <- 0
  summation = 0
  while(summation <= 1)
  {
    number = runif(n = 1, min = 0, max = 1)
    summation = summation + number
    count = count + 1
  }
  return(count)
}

store <- numeric(length = 1000)
for(r in 1:1000)
{
  store[r] <- exceed()
}

#question 3c
exceed <- function()
{
  count <- 0
  summation = 0
  while(summation <= 1)
  {
    number = runif(n = 1, min = 0, max = 1)
    summation = summation + number
    count = count + 1
  }
  return(count)
}

store <- numeric(length = 1000)
for(r in 1:1000)
{
  store[r] <- exceed()
}

answer = mean(store)

#question 4a
attempts = function(age)
{
  count = 0
  candles = age
  while(candles > 0)
  {
    blew = sample(x = 1:candles, size = 1)
    candles = candles - blew
    count = count + 1
  }
  return(count)
}

#question 4b
attempts = function(age)
{
  count = 0
  candles = age
  while(candles > 0)
  {
    blew = sample(x = 1:candles, size = 1)
    candles = candles - blew
    count = count + 1
  }
  return(count)
}

store <- numeric(length = 1000)
for(r in 1:1000)
{
  store[r] <- attempts(25)
}

#question 4c
attempts = function(age)
{
  count = 0
  candles = age
  while(candles > 0)
  {
    blew = sample(x = 1:candles, size = 1)
    candles = candles - blew
    count = count + 1
  }
  return(count)
}

store <- numeric(length = 1000)
for(r in 1:1000)
{
  store[r] <- attempts(25)
}

tell = mean(store)

#question 4d
attempts = function(age)
{
  count = 0
  candles = age
  while(candles > 0)
  {
    blew = sample(x = 1:candles, size = 1)
    candles = candles - blew
    count = count + 1
  }
  return(count)
}

store <- numeric(length = 1000)
for(r in 1:1000)
{
  store[r] <- attempts(30)
}

tell = mean(store)
