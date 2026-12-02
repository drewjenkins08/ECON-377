library(wooldridge)
data('sleep75')
data('discrim')
data('hprice1')

# 5: finding critical value given df (5% level)
qt(.975, df = 34)

# 6: finding critical value given df (1% level)
alpha2 = .005 # (this is just the significance level divided by 2, and then you subtract 1 to get the critical value)
qt(1 - alpha2, df = 10)

# 7: finding t-value given bjhat, sebjhat, H0
bjhat = .24
sebjhat = .07
H0bj = .5
(bjhat - H0bj) / sebjhat

# 14: finding t-value
reg = lm(sleep ~ totwrk + educ + age, data = sleep75)
s = summary(reg)$coefficients
s
teduc = s[3, 3]
teduc

# 15: finding df at a given critical value
df = reg$df.residual
qt(.05, df)

# 17:
reg2 = lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
s2 = summary(reg2)$coefficients
s2
tblck = s2[2, 3]
tblck

# 18:
df = reg2$df.residual
qt(.995, df)

# 20:
reg3 = lm(log(price) ~ log(assess), data = hprice1)
s3 = summary(reg3)$coefficients
s3
t3 = (s3[2, 1] - 1) / s3[2, 2]
t3