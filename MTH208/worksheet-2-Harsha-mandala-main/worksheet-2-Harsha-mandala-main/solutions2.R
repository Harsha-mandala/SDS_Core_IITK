### Solutions to Worksheet 2 ###

## Problem 1
# We can also add conditions
# for only positive integers
fact <- function(n)
{
  track <- 1
  for(i in 1:n)
  {
    track <- track * i
  }
  return(track)
}


## Problem 2
euler <- function(n)
{
  nlim <- (1 + 1/n)^(n)
  return(nlim)
}
euler(3)
# checking comparisons with e
euler(10000) - exp(1)


## Problem 3
seat <- read.csv("https://dvats.github.io/assets/course/mth208/seating.csv")
seat[seat$Roll.No == 231080098, ]

## Problem 4
# make sure seating.csv is downloaded 
# to your working directory
# use getwd() to find your working directory
seat <- read.csv("seating.csv")






## Problem 5
seat <- read.csv("https://dvats.github.io/assets/course/mth208/seating.csv")

# MSc students have 9 digit ids, and BS students have 6 digit roll numbers
# have roll number > 1000000
msc <- seat[seat$Roll > 1000000, ]  #  data of only msc students
length(msc$Roll)  

bsc <- seat[seat$Roll < 1000000, ]  #  data of only bsc students
length(bsc$Roll)  



## Problem 6
cricket <- read.csv("battingbowling.csv")


## Problem 6(a)
allround_index <- (cricket$Batting > 25 & cricket$Bowling < 40)
allround <- cricket[allround_index, ]

# presents the frequencies of all teams
tab <- table(allround$Team)

# NZ is largers, SA is smallest
which.min(tab)
which.max(tab)



## Problem 7
plot(x = 1:10, y = 1:10, type = "l", xlab = "x", ylab = "y", 
	main = "Y = X Plot")


## Problem 8
# Making a function for (1 + 1/n)^n
fx <- function(n)
{
  rtn <- (1 + 1/n)^n
  return(rtn)
}

# defining a vector of n = 1, ..., 1000
n <- 1:1e3

# calculating fn for each n
# function is easily vectorizable
fn <- fx(n)

# making a plot
plot(n, fn, type = "l")
abline(h = exp(1), col = "red")
