#######################################
## My Solution to Assignment 1
#######################################

tennis <- function(p)
{
  # at least 3 games have to be played
  count <- 3
  points <- rbinom(n = count, size = 1, prob = p)
  stef_win <- sum(points)
  
  diff <- 0

  while( diff < 2  | (max(stef_win, count-stef_win) < 4) )
  {
    count <- count + 1
    new_point <- rbinom(1, 1, p)
    stef_win <- stef_win + new_point

    diff <- abs(stef_win - (count - stef_win))
  }
  return(count)
}


games <-  numeric(length = 1e5)
for(i in 1:1e5)
{
  games[i] <- tennis(p = .60)
}
my.ans = mean(games)
# my.ans