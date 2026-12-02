# PS 13:
library(wooldridge)
data('wage1')
data('ceosal1')
data('bwght')

# 3: finding df for bjhat
k = 5
n = 182
df = n - k - 1
df

# 4: finding t-value given bjhat and sebjhat
bjhat = -1.81
sebjhat = 1.09
bjhat / sebjhat

# 5: finding t-value given wooldridge data
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
est = summary(reg)$coefficients[4, 1]
se = summary(reg)$coefficients[4, 2]
est / se # should be the same as the line below
summary(reg)$coefficients[4, 3] # should be the same as the line above ^

# 6: finding critical value given df and significance level
df = 34
qt(.95, df)

# 8:
df = 34
qt(.05, df)

# 11: another example of #5
reg2 = lm(log(salary) ~ log(sales) + roe, data = ceosal1)
est2 = summary(reg2)$coefficients[3,1]
se2 = summary(reg2)$coefficients[3,2]
est2 / se2
summary(reg2)$coefficients[3,3]
summary(reg2)

# 12: another example of #6
n = nrow(ceosal1)
k = 3
df = n - k - 1
qt(.95, df)

# 14: another example of #5 and 11
reg3 = lm(bwght ~ cigs + faminc, data = bwght)
est3 = summary(reg3)$coefficients[2, 1]
se3 = summary(reg3)$coefficients[2,2]
est3 / se3
summary(reg3)$coefficients[2,3]

# 15: another example of #6 and 12
n = nrow(bwght)
k = 2
df = n - k - 1
qt(.01, df)

# 17:
.0113 * 100

# 18: 
sdb1hat = 1.02
SST1 = sqrt(16)
sdb1hat / SST1

# 19: finding rj2 given log-level MLR
reg4 = lm(log(wage) ~ educ + exper + tenure, data = wage1)
reg4.2 = lm(tenure ~ educ + exper, data = wage1)
Rj2 = summary(reg4.2)$r.squared
Rj2

# 20: finding log-log MLR given price at 2000 sqrft with 3 bdrms
reg5 = lm(log(price) ~ log(sqrft) + bdrms, data = hprice1)
b0 = reg5$coefficients[1]
b1 = reg5$coefficients[2]
b2 = reg5$coefficients[3]
exp(b0 + b1 * log(2000) + b2 * 3)

# 21: 
b2 = -2.4
delta1tidle = -.84
b2 * delta1tidle