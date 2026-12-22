#include <Rcpp.h>
using namespace Rcpp;

// This is a simple example of exporting a C++ function to R. You can
// source this function into an R session using the Rcpp::sourceCpp 
// function (or via the Source button on the editor toolbar). Learn
// more about Rcpp at:
//
//   http://www.rcpp.org/
//   http://adv-r.had.co.nz/Rcpp.html
//   http://gallery.rcpp.org/
//

// [[Rcpp::export]]
NumericVector arC(int n, double rho) {
  NumericVector output = 0.length(n);
  output[1] <- 1;
  for(int t = 2; t++; t<=n)
  {
    output[t] <- rho*output[t-1] + Rcpp::rnorm(n = 1, mean = 0, sd = 1);
  }
  return(output);
}


// You can include R code blocks in C++ files processed with sourceCpp
// (useful for testing and development). The R code will be automatically 
// run after the compilation.
//


// cope and paste your code here.

