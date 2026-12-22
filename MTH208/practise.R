#question 1
greet = function(input)
if(input == 1)
  {
  paste("Hello World")
  }
if(input == 0)
  {
  paste("Mellow World")
}
#vector question 6
vect = numeric(length = 500)
num = 2
num2 = 1
for(i in 1:500)
  {
  vect[i] = num
  num = num + 2
  num2 = num2 * vect[i]
}
vect
num2
#vector question 8
fibonnaci = function(n)
{
  vect = integer(length = n)
  for(i in 3:n)
  {
    vect[1] = 0
    vect[2] = 1
    vect[i] = vect[i - 1] + vect[i - 2]
  }
  return(vect)
}
#vector question 3
count_greater_than_mean <- function(vec) 
{
  mean_val <- mean(vec)
  sum(vec > mean_val)
}

# Example usage
vec <- c(1, 2, 3, 4, 5, 10, 30)
count_greater_than_mean(vec)

count_greater_than_mean <- function(vec) 
{
  mean_val <- mean(vec)
  sum(vec > mean_val)
}

# Example usage
vec <- c(1, 2, 3, 4, 5, 10, 30)
count_greater_than_mean(vec)

### Matrices ###
# Question 1 #

req_mat = matrix(0, nrow = 10, ncol = 10)
for(i in 1:nrow(req_mat))
{
  for (j in 1:ncol(req_mat))
    {
    req_mat[i,j] = i*j
    
    }
}

# Question 2 #

colSums(req_mat)

# Question 3 #

new_mat = matrix(0, nrow = 6, ncol = 6)
for(i in 1:nrow(new_mat))
{
  for (j in 1:ncol(new_mat))
  {
    outcomes = sample(1:6, size = 2)
    new_mat[i,j] = sum((outcomes))
  }
}
new_mat

### Images ###



