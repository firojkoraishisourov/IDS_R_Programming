day1 <- 25.5
day2 <- 30.0
day3 <- 32.4
day4 <- 28.5

#degree to fahrenheit
f1 <- (day1 * 9/5) + 32
f2 <- (day2 * 9/5) + 32
f3 <- (day3 * 9/5) + 32
f4 <- (day4 * 9/5) + 32

print("Degree in fahrenheit :")
print(f1)
print(f2)
print(f3)
print(f4)

temp <- c(f1, f2, f3, f4)

maximum <- max(temp)
minimum <- min(temp)
average <- mean(temp)

print(maximum)
print(minimum)
print(average)