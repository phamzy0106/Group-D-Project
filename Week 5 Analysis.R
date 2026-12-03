# --------------------------------------------------------------------------------
# Week 5: Residuals and diagnostics, applied to the group project data
# Response: injured (1 = injured during season, 0 = not)
# Explanatory variable: training_load (weekly training intensity, 1 = low to 5 = high)
# Same approach as the turtle example: group the players by training load so each

players <- read.csv("league_players.csv", header = T)

injury <- aggregate(injured ~ training_load, data = players, FUN = sum)
injury$total <- aggregate(injured ~ training_load, data = players, FUN = length)$injured
injury$not_injured <- injury$total - injury$injured
injury  

# Plot proportion injured against training load
plot(injury$training_load, injury$injured / injury$total,
     xlab = "Training Load", ylab = "Proportion Injured")

# --------------------------------------------------------------------------------
# Create response (successes = injured, failures = not injured)
y = cbind(injury$injured, injury$not_injured)

# Fit logistic regression model
fit1 <- glm(y ~ training_load, data = injury, family = binomial)
summary(fit1)

# Plot residuals to check model (fit1) -> Used deviance and Pearson
par(mfrow = c(1,2))
plot(fitted(fit1), resid(fit1, type = "deviance"),
     xlab = "Fitted", ylab = "Deviance Residual", main = "Linear fit")
plot(fitted(fit1), resid(fit1, type = "pearson"),
     xlab = "Fitted", ylab = "Pearson Residual", main = "Linear fit")
par(mfrow = c(1,1))

# Add Quadratic term
fit2 <- glm(y ~ poly(training_load, 2), data = injury, family = binomial)
summary(fit2)
anova(fit2, test = "Chisq")

# Plot residuals for quadratic model (fit2)
par(mfrow = c(1,2))
plot(fitted(fit2), resid(fit2, type = "deviance"),
     xlab = "Fitted", ylab = "Deviance Residual", main = "Quadratic fit")
plot(fitted(fit2), resid(fit2, type = "pearson"),
     xlab = "Fitted", ylab = "Pearson Residual", main = "Quadratic fit")
par(mfrow = c(1,1))

# Repeat for the cubic and quartic term, starting with the cubic term (fit3)
fit3 <- glm(y ~ poly(training_load, 3), data = injury, family = binomial)
summary(fit3)
anova(fit3, test = "Chisq")
par(mfrow = c(1,2))
plot(fitted(fit3), resid(fit3, type = "deviance"),
     xlab = "Fitted", ylab = "Deviance Residual", main = "Cubic fit")
plot(fitted(fit3), resid(fit3, type = "pearson"),
     xlab = "Fitted", ylab = "Pearson Residual", main = "Cubic fit")
par(mfrow = c(1,1))

# The quartic function
# NOTE: there are only 5 training load levels, so the quartic model has 5 parameters
# for 5 points. It is the saturated model: it fits exactly, deviance = 0, residuals = 0.
fit4 <- glm(y ~ poly(training_load, 4), data = injury, family = binomial)
summary(fit4)
anova(fit4, test = "Chisq")
par(mfrow = c(1,2))
plot(fitted(fit4), resid(fit4, type = "deviance"),
     xlab = "Fitted", ylab = "Deviance Residual", main = "Quartic fit")
plot(fitted(fit4), resid(fit4, type = "pearson"),
     xlab = "Fitted", ylab = "Pearson Residual", main = "Quartic fit")
par(mfrow = c(1,1))

# Goodness of fit for the linear model: residual deviance vs chi-squared on its df
1 - pchisq(deviance(fit1), df.residual(fit1))

# --------------------------------------------------------------------------------
# Create a data frame with the same variable name as in the model
load_seq <- seq(from = 1, to = 5, by = 0.01)
newdata <- data.frame(training_load = load_seq)

# Plot observed data
plot(injury$training_load, injury$injured / injury$total, pch = 16,
     xlab = "Training Load", ylab = "Proportion Injured", main = "Fitted Curves",
     ylim = c(0, 0.35))

# Add fitted curves using predict()
lines(load_seq, predict(fit1, newdata = newdata, type = "response"), col = "red")
lines(load_seq, predict(fit2, newdata = newdata, type = "response"), col = "cyan")
lines(load_seq, predict(fit3, newdata = newdata, type = "response"), col = "pink")
lines(load_seq, predict(fit4, newdata = newdata, type = "response"), col = "green")

legend("topleft", legend = c("Linear", "Quadratic", "Cubic", "Quartic"),
       col = c("red", "cyan", "pink", "green"),
       lty = 1,
       cex = 0.5)

# --------------------------------------------------------------------------------
