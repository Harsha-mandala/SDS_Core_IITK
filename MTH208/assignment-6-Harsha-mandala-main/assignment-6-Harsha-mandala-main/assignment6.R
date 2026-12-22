## paste all your relevant code here
## Make sure your code runs without errors.
#set your working directory
load("assign6.Rdata")

#f(n) = (1/(2*pi)^0.5)*exp((-0.5)*(n^2))
#since this function gives value 0 for large values of n.In order to calculate prob_vec we proceed by taking logarithms.
log_f = function(n)
{
  k = (-0.5)*log(2)-(0.5)*log(pi)-(n^2)/2
  return(k)
}

#from the expression of p we can calculate log(p) and store it in vector log_p
#here log_p is a vector and log_f is a function
log_p = log_f(x_vec) - log_f(y_vec)
#for prob_vec take exponential of log_p
prob_vec = exp(log_p)
