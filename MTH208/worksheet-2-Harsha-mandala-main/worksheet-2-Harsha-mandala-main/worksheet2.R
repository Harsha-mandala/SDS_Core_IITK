#question 1
factorial = function(n)
{
  ans = 1
  for(i in 1:n){
    ans = ans*i
  }
  return(ans)
}
#second way
fact = function(n)
{
  prod(1:n)
}
#question 2
RHS = function(n)
{
  answer = (1 + 1/n)^n
  return(answer)
}
#question 3
seat <- read.csv("https://dvats.github.io/assets/course/mth208/seating.csv")
seatno = seat[seat$Roll.No == 230628, ]

#question 4
seat = read.csv("C:/Users/MTH/Downloads/worksheet-2-Harsha-mandala-main/worksheet-2-Harsha-mandala-main/seating.csv")
setwd("C:/Users/MTH/Downloads/worksheet-2-Harsha-mandala-main/worksheet-2-Harsha-mandala-main")
seatno = seat[seat$Roll.No == 230628, ]

## Problem 5
seat <- read.csv("https://dvats.github.io/assets/course/mth208/seating.csv")

# MSc students have 9 digit ids, and BS students have 6 digit roll numbers
# have roll number > 1000000
msc <- seat[seat$Roll > 1000000, ]  #  data of only msc students
length(msc$Roll)  

bsc <- seat[seat$Roll < 1000000, ]  #  data of only bsc students
length(bsc$Roll)

#question 7
x = 1:10
y = x
plot(x, y, type = "l")

#question 8
x = 1:1000
y = (1 + 1/x)^x
plot(x, y, type = "l")
abline(h = exp(1), col = "red")