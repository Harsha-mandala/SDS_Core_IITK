#include <Rcpp.h>
using namespace Rcpp;

// [[Rcpp::export]]
NumericVector arC(int n, double rho) 
{
  NumericVector output(n);
  output[0] = 1;
  
  NumericVector noise = Rcpp::rnorm(n,0.0, 1.0);
  for(int i = 1; i <n; i++)
  {
    output[i] = rho*output[i-1] + noise[i];
  }
  return output;
}


