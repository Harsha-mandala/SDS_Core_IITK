### Asisignment 1 ###
## question 1
tennis <- function(p)
{
  #imagine as if player1 wins count as 1 and if player2 wins count as zero
  #similar to coin toss with different probabilities
  
  A = 0
  B = 0
  while((A - B  < 2) & (A<4 & B<4))
  {
    point = rbinom(n = 1, size = 1, prob = c(p, 1 - p))
    if(point == 1)
    {A = A + 1}
    else
    {B = B + 1}
  }
  x = A + B
  return(x)
}

## question 2
games <- numeric(length = 1000)
for(i in 1:1000)
{
  games[i] <- tennis(0.6)
}
ans <- mean(games)
### Paste all your code here and save 
