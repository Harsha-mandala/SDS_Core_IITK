## paste only MatNorm function here, AND NOTHING ELSE
MatNorm <- function(A, type)
{
  value <- 0
  
  if(type = "frob")
  {
    B = A^2
    value <- sum(B)
  }
  if(type = "max")
  {
    C = mod(A)
    value <- which.max(C)
  }
  else
    {
    paste("Invalid norm type")
      break
    }
  return(value)
}
