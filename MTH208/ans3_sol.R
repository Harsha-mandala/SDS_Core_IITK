# Accepting both solutions
# Since Frobenius norm definition was wrong

MY.MatNorm1 <- function(A, type)
{
  value <- 0
  temp <- 0
  if(type == "frob")
  {
    value <- sum(A^2)
  }else if(type == "max")
  {
    value <- max(abs(A))
  }else{
    stop("Invalid norm type") 
  }
  return(value)
}


MY.MatNorm2 <- function(A, type)
{
  value <- 0
  temp <- 0
  if(type == "frob")
  {
    value <- sqrt(sum(A^2))
  }else if(type == "max")
  {
    value <- max(abs(A))
  }else{
    stop("Invalid norm type") 
  }
  return(value)
}



