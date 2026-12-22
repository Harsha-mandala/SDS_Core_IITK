## paste all your code here for Problem 1 of the exam
smallWorld <- function()
{
  n.population <- 1e5
  n.friends <- 150
  n.encounters <- 500
  # since prob of meeting a person is equal
  # assign numbers to people and give 1 to 150 numbers to our friends
  population = c(1:n.population)
  friends = c(1:n.friends)
  days = 1
  while(sum(sample(population,n.encounters) == friends) == 0)
  {
    #the condition in while checks are there any friens in the 500 people we met
    days = days + 1
  }
  return(days)
}
