library(wooldridge)
data('ceosal2')

# 6: finding upper bound given bjhat, sebjhat, df
bjhat = 2.02
sebejhat = 1.48
df = 12
c = qt(.975, df)
bjhat + c * sebejhat

# 9: finding two sided p-value
reg = lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)
s = summary(reg)$coefficients
s
round(s[3, 4], 2)

# 11:
confint(reg, level = 0.99)

# 12: Finding t-value
bjhat = s[2, 1]
sebjhat = s[2, 2]
t = (bjhat - .2) / sebjhat
t

# 13: finding the two-sided p-value for #12
2 * (1 - pt(abs(t), df = reg$df.residual))

# 14: finding the lower bound
confint(reg, level = .95)