set.seed(1)
n <- sample(50:100,1)
mu <- runif(1,2,5)
sgm <- runif(1,0.5,1.5)
coffe<-rnorm(n,mu,sgm)

mean_coffe <- mean(coffe)
sd_coffee <- sd(coffe)
h_coffee <-hist(coffe, xlim = c(0,10),ylim = c(0, 25))
abline(v = mean_coffe, col = "red")
abline(v=mean_coffe-sd_coffee, col = "blue")
abline(v=mean_coffe+sd_coffee, col = "blue")

legend("topleft",
       legend = c("Mean", "Mean +- 1 SD"),
       col    = c("red", "blue"),
       lty = 1, lwd = 2, bg = "white")