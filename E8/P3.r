mu <- 2
sigma <- sqrt(0.25)               # 0.5
n <- 40
sigma_xbar <- sigma / sqrt(n)     # 0.0791

x <- seq(from = 0, to = 4, length.out = 500)   # mu ± 4*sigma of the wide curve

# peak of the narrow curve, for ylim
ymax <- dnorm(mu, mean = mu, sd = sigma_xbar) * 1.1

par(mfrow = c(1, 2))

## Single tree
plot(x, dnorm(x, mean = mu, sd = sigma), type = "l",
     ylim = c(0, ymax), xlab = "height (m)", ylab = "density",
     main = "Single tree")
abline(v = qnorm(c(0.025, 0.975), mu, sigma), lty = 2, col = "blue")      # 95%
abline(v = qnorm(c(0.0005, 0.9995), mu, sigma), lty = 3, col = "red")     # 99.9%
legend("topright", c("95%", "99.9%"), lty = c(2, 3), col = c("blue", "red"))

## Sample mean
plot(x, dnorm(x, mean = mu, sd = sigma_xbar), type = "l",
     ylim = c(0, ymax), xlab = "height (m)", ylab = "density",
     main = "Sample mean (n = 40)")
abline(v = qnorm(c(0.025, 0.975), mu, sigma_xbar), lty = 2, col = "blue")
abline(v = qnorm(c(0.0005, 0.9995), mu, sigma_xbar), lty = 3, col = "red")
legend("topright", c("95%", "99.9%"), lty = c(2, 3), col = c("blue", "red"))


set.seed(1)
heights <- rnorm(n = 40, mean = 2, sd = 0.5)
hist(heights, freq = FALSE, xlab = "height (m)", main = "40 simulated trees")
lines(x, dnorm(x, mean = mu, sd = sigma), col = "red")
mean(heights); sd(heights)   # should be close to 2 and 0.5