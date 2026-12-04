### Useful R Commands for quizzes/tests
library(wooldridge)
data("wage1")
data("bwght")
data('ceosal1')
data('gpa1')
data('hprice1')

## variance (Sx^2):
x = c(1,1,1)
var(x)
# or (given EX and EX^2):
EX2 = 4
EX = 20
EX2 - EX^2

## standard deviation (Sx):
x = c(0,6,2)
sd(x)
# or if given a sigma and SSTx:
sigma = .81
SSTx = 6
sdx = sigma / sqrt(SSTx)
sdx
# or given sigma and a vector:
x = c(1,3,4,5,9)
sigma = 5
sd_b1 = sigma / sqrt(sum((x - mean(x))^2))
sd_b1
# or if given EX and EX^2:
EX = 4
EX2 = 27
varx = EX2 - EX^2
sdx = sqrt(varx)
sdy = 3 * sdx
sdy

## covariance (Sxy):
x = c(1,1,1)
y = c(1,1,1)
cov(x, y)
# or given a table with x and y with probabilities
x = c(5,6,5)
y = c(5,6,2)
probs = c(.2,.3,.5)
EX = sum(x * probs)
EY = sum(y * probs)
EXY = sum(x * y * probs)
EXY - EX * EY
# or if given x and y vectors
x <- c(6, 3, 6)
y <- c(0, 4, 1)
xbar <- mean(x)
ybar <- mean(y)
cov_xy <- sum((x - xbar) * (y - ybar)) / (length(x) - 1)
cov_xy

## correlation: (range: [-1, 1])
EXY = 1
EX = 1
EY = 1
EXY - EX * EY
# or (given cov and sd(x and y)):
covxy = 1
sdx = 4
sdy = 5
covxy / (sdx * sdy)
# or given a x, y, and probs
x = c(2, 3, 4, 8)
y = c(1, 10, 12, 3)
p = c(0.2, 0.3, 0.4, 0.1)
EX = sum(x * p)
EY = sum(y * p)
EXY = sum(x * y * p)
covXY = EXY - EX * EY
EX2 = sum(x^2 * p)
EY2 = sum(y^2 * p)
varX = EX2 - EX^2
varY = EY2 - EY^2
sdX = sqrt(varX)
sdY = sqrt(varY)
corXY = covXY / (sdX * sdY)
corXY

## percent change:
xnew = 4.8
xold = 4.2
(xnew - xold) / xold * 100

## percentage point change (difference in the actual points):
xnew = 4.2
xold = 4.8
xnew - xold

## E[X]:
values = c(6,4,5)
prob = c(.2,.3,.5)
sum(values * prob)

## E[X^2]:
values = c(8,5,7)
prob = c(.2,.5,.3)
sum((values^2) * prob)

## E[aX + bY]:
a = 3
b = 5
EX = 3
EY = 3
(a * EX) + (b * EY)

## Var(aX + bY):
varx = 10
vary = 10
covxy = -5.9
a = 2
b = -2
a^2 * varx + b^2 * vary + 2 * a * b * covxy

## E[Y | X = x]:
values = c(13,23,38)
probs = c(.5,.3,.2)
EY = sum(values * probs)
EY # it could end here, go further if it gives you an equation with the question
2 * EY + 5

## E[aY + b | X = x]:
EYX = 6
a = 3
b = 7
a * EYX + b

## OLS, regressing y on x:
x = c(1,5,8,9,13,15)
y = c(4,6,6,13,4,13)
reg = lm(y ~ x)
uhat = resid(reg)
sum(x * uhat)

## OLS slope (bhat_1):
covxy = -6
varx = 4
covxy / varx
# or if given correlation, standard deviation, and variance:
corxy = -6
vary = 4
sdx = 5
corxy / (sdx * sqrt(vary))
# or if given 
# or given vectors:
x = c(6,5,8)
y = c(1,8,4)
cov(x, y) / var(x)
# or given a table of x, y, and probs:
x = c(1,2,4,7)
y = c(3,9,5,12)
probs = c(.1,.4,.3,.2)
EX = sum(x * probs)
EY = sum(y * probs)
EXY = sum(x * y * probs)
EX2 = sum(x^2 * probs)
EY2 = sum(y^2 * probs)
covxy = EXY - EX * EY
varx = EX2 - EX^2
vary = EY2 - EY^2
covxy / (sqrt(varx) * sqrt(vary))
# or given wooldridge data
reg = lm(wage ~ educ, wage1)
b1 = reg$coefficents[2]

## OLS intercept (bhat_0):
xbar = 1
ybar = 1
bhat_1 = 1
ybar - bhat_1 * xbar
# or if given vectors for x and y:
x = c(2,7,2)
y = c(2,0,2)
xbar = mean(x)
ybar = mean(y)
bhat_1 = cov(x, y) / var(x)
ybar - bhat_1 * xbar
# or given wooldridge data:
reg2 = lm(wage ~ educ, data = wage1)
b0 = reg2$coefficients[1]

## fitted regression line (finding yhat):
# also known as finding sample mean of y given b0hat, b1hat, and mean of x
b0 = 7
b1 = 2.2
x = 3
b0 + b1 * x
# or finding OLS line and predicted yhat at given x value:
x = c(1,6,4)
y = c(4,10,3)
xbar = mean(x)
ybar = mean(y)
b1 = cov(x, y) / var(x)
b0 = mean(y) - mean(x) * b1
b0 + b1 * 6 # in coefficient put thex value your predicted at

## for sample x and y vectors, find OLS slope:
x = c(2,3,6)
y = c(8,3,4)
sum((x - mean(x)) * (y - mean(y))) / sum((x - mean(x))^2)

## finding SSR from yhat and given vectors:
x = c(4,9,7)
y = c(14,2,13)
yhat = -1 + 8/10 * x  # make sure to change fraction
sum((y - yhat)^2)

# SST = Total Sum of Squares (sum(yi - ybar)^2)
# SSR = Sum of Squared Residuals (sum(yhat - bhat_0 - bhat_1 * xi)^2)
# SSE = Sum of Squares Error

# SSTx = sum(xi - xbar)^2
x = 1
xbar = 1
SST = sum((x - mean(x))^2)
# for wooldridge data:
SSTj <- sum((hprice1$bdrms - mean(hprice1$bdrms))^2)
SSTj

## SSE = SST - SSR (finding SSE from SST and SSR):
SST = 374
SSR = 88
SST - SSR
# finging SSE from wooldridge:
reg = lm(bwght ~ faminc, data = bwght)
R2 = summary(reg)$r.squared
SST = sum((bwght$bwght - mean(bwght$bwght))^2)
R2 * SST

## R^2 = 1 - SSR / SST (finding R^2 from SSR and SST):
SSR = 264
SST = 2
1 - SSR / SST
# what fraction of variation in y is unexplained:
SSR = 96
SST = 264
SSR / SST
## SSR = (1 - R^2) * SST (finding SSR from R^2 and SST):
SST = 121
R2 = .25
(1 - R2) * SST
# SSR from SSE and R^2:
SSE = 52
R2  = 0.6
SST = SSE / R2
SST - SSE

## R^2 = SSE / SST (finding r^2 from SSE and SST):
SSE = 72
SST = 339
SSE / SST

## finding SST from n, sample variance:
n <- 15
vary <- 15 # Sy2
SST <- vary * (n - 1)
SST

## sample size (how many ____ are in sample):
nrow(wage1)

## sample mean:
mean(wage1$wage)

## sample standard deviation:
sd(wage1$educ)

## R^2 from wooldridge data:
sum((wage1$wage - mean(wage1$wage))^2)
summary(reg)$r.squared

## level-level finding change in y frmo a change in x:
beta1 = 10
x = 10
beta1 * x

## log-level finding change in y from a change in x:
beta1 = .078
x = 2
beta1 * x * 100

## level-log finding change in y from change in x:
beta1 = 56.1
deltax = 7
(beta1 / 100) * deltax

## log-log finding change in y from a change in x:
beta1 = 1.5
deltax = -3
beta1 * deltax

# finding percent y changes given a change in x1 and x2
b1 = .087
b2 = -.006
x1 = 1
x2 = 2
100 * (b1 * x1 + b2 * x2) # note: this is percent change, if its just askign for value take away th *100

# wooldridge, percent change of a function given MLR regression
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
bwage = reg$coefficients[1]
beduc = reg$coefficients[2]
bexper = reg$coefficients[3] 
btenure = reg$coefficients[4] 
100 * (beduc * 1 + btenure * 2) # make sure you change betas in formula to be consistent with whats asked

# finding predicted b0 given values for b1, b2, b3
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
bwage = reg$coefficients[1]
beduc = reg$coefficients[2]
bexper = reg$coefficients[3] 
btenure = reg$coefficients[4] 
exp(bwage + (beduc * 16) + (bexper * 5) + (btenure * 1))
coef(reg)

# finding sample mean y given x1bar, x2bar and MLR
b0 = 7
b1 = 3.8
b2 = .2
x1 = 15
x2 = 17
b0 + b1 * x1 + b2 * x2

# finding MLR slope given b1, b2, delta
b1tidle = .67
b2hat = -1.43
delta1tidle = -.95
b1hat = b1tidle - b2hat * delta1tidle
b1hat

# finding SLR predicted y given change in x:
reg = lm(wage1$wage ~ wage1$tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b1 * 14 # change number to whatever change is

## finding what percentage of sample variation explained by independent variable
reg = lm(wage ~ tenure, data = wage1)
summary(reg)$r.squared * 100
# or finding residual of a specific dataset
summary(reg)$resid[2]

# finding b2hat * delta1tidle:
regMLR = lm(price ~ bdrms + sqrft, data = hprice1)
bhat2MLR = regMLR$coefficients[3] # change coef number based on what slope it asks for

regSLR = lm(sqrft ~ bdrms, data = hprice1)
deltatidle = regSLR$coefficients[2] # change coef number based on what slope it asks for
bhat2MLR * deltatidle

# degrees of freedom (df):
n = 1 # if need to do it from wooldridge, remember nrow()
k = 1 # number of independent variables
df = n - k - 1
df

# SSTj: (total sum of squares for a specific independent variable)
SSTj = sum((hprice1$bdrms - mean(hprice1$bdrms))^2) # change variable names for different regressions given, (sum of the x value - the mean of x, squared)
SSTj

## sigmahat:
# (on exam)
n = 37
SSR = 2354
k = 4
df = n - k - 1 # use this is you have to find it
# df = 1 # use this if your given the df variable
sigmahat = sqrt(SSR / df)
sigmahat
# or given n, and SSR:
n = 35
SSR = 381
sigmahat2 = SSR / (n - 2)
sigmahat2
# wooldridge, finding sigmahat having to find df, and then use df to get sigmahat (on exam)
reg3 = lm(wage ~ educ + exper + IQ, data = wage2)
n = nrow(wage2)
k = 3
df = n - k - 1
SSR = sum(reg3$residuals^2)
sigmahat = sqrt(SSR / df)
sigmahat
# finding Rj^2 from above ^ (example finds Rj2 for educ)
summary(lm(educ ~ exper + IQ, data = wage2))$r.squared # it will ask what variable you want to find Rj2 from, that is new dep. var. and old dep. var. now independent

# Rj2:
reg = lm(bdrms ~ sqrft + lotsize, data = hprice1)
Rj2 = summary(reg)$r.squared
Rj2

## standard error:
sigmahat = 1
Rj2 = 1
SSTj = 1
se = sigmahat / sqrt(SSTj * (1 - Rj2))
# finding the standard error of b1 given, n, SSR, SSTx
n = 12
SSR = 563
SSTx = 20
sigmahat = SSR / (n - 2)
seb1 = sqrt(sigmahat / SSTx)
seb1
# finding standard error given n, sigmahat, sdx
n = 10
sigmahat = 5.4
sdx = .8
SSTx = (n - 1) * (sdx)^2
sigmahat / sqrt(SSTx)
# finding standard error given k, n, and ssr
n = 49
k = 2
SSR = 1383
df = n - k - 1
sigmahat = sqrt(SSR/df)
sigmahat
# finding standard error from a regression: (the fast way)
reg3 = lm(price ~ sqrft + bdrms + lotsize, data = hprice1) # so in this circumstance if you put a 3, you find se of bdrms
summary(reg)$coefficients[2, 2] # assuming MLR, put the variable you are finding the standard error from in the first value of brackets

## finding sample mean y given x1bar, x2bar and MLR
b0 = 2
b1 = .6
b2 = 1.4
x1 = 3
x2 = 7
b0 + b1 * x1 + b2 * x2

## finding change in y given a change in x1 and x2
b1 = 2.5
b2 = -2.7
x1 = 6
x2 = 3
b1 * x1 + b2 * x2

## computing average of a variable at the means of other variables in a MLR
reg2 = lm(colGPA ~ ACT + hsGPA, data = gpa1)
b1 = reg2$coefficients[1] # colGPA
b2 = reg2$coefficients[2] # ACT
b3 = reg2$coefficients[3] # hsGPA
b1 + (b2 * mean(gpa1$ACT) + b3 * mean(gpa1$hsGPA))

## solving for a variable given fixed values for other variables, MLR (change variables to match the problem)
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
b1 = reg$coefficients[1] # wage
b2 = reg$coefficients[2] # educ
b3 = reg$coefficients[3] # exper
b4 = reg$coefficients[4] # tenure
exp(b1 + (b2 * 12) + (b3 * 10) + (b4 * 3)) # change the blue numbers for the different values given
# or if SLR:
reg = lm(wage1$wage ~ wage1$tenure)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b0 + (b1 * 15)

# finding prediction given log-log function with fixed values
reg2 = lm(log(salary) ~ log(sales) + roe, data = ceosal1)
b0log = reg2$coefficients[1] # salary 
b1log = reg2$coefficients[2] # sales
b2log = reg2$coefficients[3] # roe
exp(b0log + b1log * log(5000) + (b2log * 15))

## finding b1hat given b1tidle, b2hat, and delta1tidle:
b1tidle = .73
b2hat = 1.23
delta1tidle = -.33
b1hat = b1tidle - b2hat * delta1tidle
b1hat
# or given vectors:
x = c(1,2,4,7,8)
y = c(7,2,4,12,12)
lm(y ~ x) # answer is under the x
resid(reg) # or if it asks for specific residual
# finding residuals given vectors with specific observations:
x = c(2,3,5,8,10,13)
y = c(15,6,5,8,4,3)
reg = lm(y ~ x)
uhat = resid(reg) # answer is whatever # term the observation is
sum(x * uhat) # so small it should just be 0.

## finding slope of a indenpendent variable on a dependent variable
reg4 = lm(bwght ~ cigs, data = bwght)
bcigs = reg4$coefficients[2]
bcigs

# finding slope of independent variable on dependent variable, holding another independent fixed
reg5 = lm(bwght ~ cigs + faminc, data = bwght)
bcigsMLR = reg5$coefficients[2]
bcigsMLR

# finding b2hat * delta1tidle from the two prompts above ^^
reg6 = lm(faminc ~ cigs, data = bwght)
delta1 = reg6$coefficients[2]
bfamincMLR = reg5$coefficients[3]
bfamincMLR * delta1

## finding predicted change in log-log, given change in x
reg = (lm(log(salary) ~ log(sales), data = ceosal1))
b1 = reg$coefficients[2]
deltaroe = 8
b1 * deltaroe
# finding predicted change in level-log, given change in x
reg = (lm(log(salary) ~ sales, data = ceosal1))
b1 = reg$coefficients[2]
deltaroe = 8
b1 * deltaroe

# 4 on quiz 10 (first part in the series):
n = 37
SSR = 2354
k = 4
df = n - k - 1 # use this is you have to find it
sigmahat = sqrt(SSR / df)
sigmahat

# 6 on quiz 10 (second part of the series):
sigmahat = 6.9
Rj2 = .56
SSTj = 131
seb1hat = sigmahat / sqrt(SSTj * (1 - Rj2))
seb1hat
# similar question to this: if sample changes, what would do sd(b1hat) be?
oldsd = 5.91
newsd = oldsd / sqrt(8) # change number to change in sample given
newsd

# 8 on quiz 10 (third part of the series):
# fidning sigmahat
sigmahat = sqrt(SSR / df)
sigmahat

## wooldridge, #10 and 12 on quiz 10, finding sebjhat from 3 peices before this (combined all the previous parts)
SSTj = sum((hprice1$bdrms - mean(hprice1$bdrms))^2)
# finding df
n = nrow(hprice1)
k = 3
df = n - k - 1
# finding Rj2 and SSR
reg = lm(bdrms ~ sqrft + lotsize, data = hprice1)
Rj2 = summary(reg)$r.squared
SSR = sum(reg3$residuals^2)
# fidning sigmahat
sigmahat = sqrt(SSR / df)
# finging sebjhat
sigmahat / sqrt(SSTj * (1 - Rj2))

## finding t-value given bjhat and sebjhat
bjhat = 5
sebjhat = 7
bjhat / sebjhat
# finding t-value given bjhat, sebjhat, and H0:
bjhat = .24
sebjhat = .07
H0bj = .5
(bjhat - H0bj) / sebjhat
# finding t-value given wooldridge data
reg3 = lm(bwght ~ cigs + faminc, data = bwght)
est3 = summary(reg3)$coefficients[2, 1]
se3 = summary(reg3)$coefficients[2,2]
est3 / se3
summary(reg3)$coefficients[2,3]
# finding t-value from a regression:
reg = lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)
s = summary(reg)$coefficients
bjhat = s[2, 1] # change numbers to align with what variables its asking [rows, columns]
sebjhat = s[2, 2]
t = (bjhat - .2) / sebjhat # change the number to the beta it gives in the question
t

## finding log-log MLR given value at a variable
reg5 = lm(log(price) ~ log(sqrft) + bdrms, data = hprice1)
b0 = reg5$coefficients[1]
b1 = reg5$coefficients[2]
b2 = reg5$coefficients[3]
exp(b0 + b1 * log(2500) + b2 * 4)

## finding SSTj
SSTj = sum((hprice1$bdrms - mean(hprice1$bdrms))^2)
# finding SSTj given n, x, and Sxj:
n = 15
Sxj = 15
SSTj = (n - 1) * (Sxj)^2
SSTj

## finding sebjhat
sigmahat = 11.1
SSTj = 889
Rj2 = .72
sigmahat / sqrt(SSTj * (1 - Rj2))
# or you can do: (if using a regression)
summary(reg3)$coefficients[3, 2]

## finding critical value given df and significance level
df = 34
qt(.95, df) # IF ALTERNATE HYPO. IS >, DO 100 - C, IF <, JUST PUT C

## finding bias (b1tidle) given deltatilde, and b2
b2 = 7.82
delta1tidle = .75
b2 * delta1tidle

## finding p-value:
# two-sided:
reg = lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)
s = summary(reg)$coefficients
s
round(s[3, 4], 2)
# find t-value:
bjhat = s[2, 1]
sebjhat = s[2, 2]
t = (bjhat - .2) / sebjhat # change number with beta it gives in question
t
# finding two sided p-value from above^
2 * (1 - pt(abs(t), df = reg$df.residual))
# shows confidence intervals
confint(reg, level = 0.95) # lower bound left, upper bound right

### general notes on accepting/failing to reject null:
## statistically significant = you reject the hypothesis
## when aj = 0 and the alternate is <:
# reject null if t < c, reject alternate if |t| > c
## when aj = 0 and the alternate is >:
# reject null if t > c, reject alternate if |t| > c
## when given graph on what is statistically significant given p-values:
# statistically significant when p < alpha(confidence interval)
