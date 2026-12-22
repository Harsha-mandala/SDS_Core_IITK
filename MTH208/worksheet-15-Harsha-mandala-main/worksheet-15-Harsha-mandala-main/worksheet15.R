 # que 1
num1 <- numeric(length = 1e3)
#num1 size = 1e3 * 8 roughly
num2 <- numeric(length = 1e6)
#num2 size = 1e6 * 8
mat1 <- matrix(runif(100*1000), nrow = 100, ncol = 1000)
#1e5 * 8
mat2 <- matrix(0, nrow = 100, ncol = 1000)
#1e5 * 8
arr <- array(0, dim = c(100,100,100))
#1e6 * 8

# que 2

stir_stab = function(n)
{
       rtn = lfactorial(n) - n*log(n) + n - 2*pi*n/2
       #factorial(n/(n^n / exp(n) * sqrt(2 * n * pi)))
         return(exp(rtn))
}
test = 10^(1:6)

plot(test,stir_stab(test),type = 'l',ylim = c(0.99, 1.05))
abline(h = 1, lty = 2)


func <- function(n = 1e3)
{
  nums <- 1:(n^2)
  mat <- matrix(nums, nrow = n, ncol = n)
  means <- apply(mat, 2, mean)
  norm.means <- sqrt(sum(means^2))
  return(norm.means)
}