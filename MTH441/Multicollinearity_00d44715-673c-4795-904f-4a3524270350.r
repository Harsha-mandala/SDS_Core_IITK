
## Contour plot of beta-hat sampling distribution
## ----------------------------------------------
## One function: OLS contour (+ optional Ridge contour) in original beta space

## --- helpers ---
ellipse_points <- function(S, m, level = 0.95, npts = 400) {
  E <- eigen(S, symmetric = TRUE)
  # guard tiny numerical negatives
  vals <- pmax(E$values, 0)
  axes <- sqrt(qchisq(level, df = 2)) * sqrt(vals)
  theta <- seq(0, 2*pi, length.out = npts)
  circ  <- rbind(cos(theta), sin(theta))
  pts   <- t(E$vectors %*% diag(axes, 2, 2) %*% circ)
  sweep(pts, 2, m, "+")
}


plot_beta_contours <- function(rho,
                               lambda = NULL,               # single value or NULL
                               n = 300,
                               beta_true = c(2, 2),
                               sigma_eps = 3,
                               level = 0.95)
{

  ## --- design with correlation rho (tilted contours) ---
  x1 <- rnorm(n)
  z <- rnorm(n)
  
  # second variate is dependent on x1 with some noise
  x2 <- rho * x1 + sqrt(pmax(1 - rho^2, 0)) * z
  X  <- scale(cbind(x1, x2), center = TRUE, scale = FALSE)
  XtX <- crossprod(X)
  
  ## --- OLS: mean & covariance ---
  mu_ols <- beta_true
  Sigma_ols <- sigma_eps^2 * solve(XtX)
  ell_ols <- ellipse_points(Sigma_ols, mu_ols, level)
  
  ## --- Ridge (if lambda provided and > 0) ---
  have_ridge <- !is.null(lambda) && is.finite(lambda) && lambda > 0
  if (have_ridge) 
  {
    A <- solve(XtX + diag(lambda, 2), XtX)    # (XtX+λI)^{-1} XtX
    mu_ridge <- drop(A %*% beta_true)
    Var_ridge <- sigma_eps^2 * A %*% solve(XtX + diag(lambda, 2))
    ell_ridge <- ellipse_points(Var_ridge, mu_ridge, level)
  }
  
  ## --- set limits from drawn objects ---
  xr <- range(ell_ols[,1])
  yr <- range(ell_ols[,2])
  if (have_ridge) {
    xr <- range(xr, ell_ridge[,1], mu_ridge[1], mu_ols[1])
    yr <- range(yr, ell_ridge[,2], mu_ridge[2], mu_ols[2])
  } else {
    xr <- range(xr, mu_ols[1]); yr <- range(yr, mu_ols[2])
  }
  pad <- 0.1 * max(diff(xr), diff(yr))
  xr <- xr + c(-pad, pad); yr <- yr + c(-pad, pad)
  
  ## --- plot ---
  plot(NULL, xlim = xr, ylim = yr,
       xlab = expression(beta[1]), ylab = expression(beta[2]),
       main = if (have_ridge)
         bquote("Samp. Dist. —  (ρ="*.(rho)*", λ="*.(lambda)*")")
       else
         bquote("Samp. Dist. —  (ρ="*.(rho)*")"))
  abline(v = beta_true[1], h = beta_true[2], col = "gray75", lty = 3)
  points(beta_true[1], beta_true[2], pch = 19)
  text(beta_true[1], beta_true[2], " True β", pos = 4, cex = 0.9)
  
  # OLS
  lines(ell_ols, lwd = 2, col = "black")
  text(ell_ols[1,1], ell_ols[1,2], "OLS", pos = 4, cex = 0.9, col = "black")
  
  # Ridge (optional)
  if (have_ridge) {
    lines(ell_ridge, lwd = 2, lty = 2, col = "blue")
    points(mu_ridge[1], mu_ridge[2], pch = 4, lwd = 2, col = "blue")
    legend("topright",
           legend = c("OLS (λ=0)", paste0("Ridge (λ=", lambda, ")")),
           col = c("black", "blue"), lwd = 2, lty = c(1,2), pch = c(NA, 4),
           bty = "n")
  } else {
    legend("topright", legend = c("OLS (λ=0)"), col = "black", lwd = 2, bty = "n")
  }
  
  invisible(list(
    X = X, XtX = XtX,
    mu_ols = mu_ols, Sigma_ols = Sigma_ols,
    mu_ridge = if (have_ridge) mu_ridge else NULL,
    Sigma_ridge = if (have_ridge) Var_ridge else NULL
  ))
}


# OLS only
par(mfrow = c(1,2))
plot_beta_contours(rho = 0.2)            
plot_beta_contours(rho = 0.99)     


# OLS + Ridge (λ=5)
plot_beta_contours(rho = 0.2, lambda = 5)                
plot_beta_contours(rho = 0.99, lambda = 5)     
