# Question 1
student_name <- "John Doe"
age <- 25
is_enrolled <- TRUE

# Question 2
x <- 15
y <- 7
z <- 3
print(x)
print(y)
print(z)
result <- (x + y) * z - (x / y)
print(result)
# result = 66 - 2.142857 = 63.85714

# Question 4
var1 = 5
var2 <- 10
20 -> var3
rm(var3)

# SECTION 2: DATA TYPES

# Question 5
class(var1)  # "character"
class(var2)  # "numeric"
class(var3)  # "integer"
class(var4)  # "logical"
class(var5)  # "complex"

# Question 6
as.numeric(var1)  # NA (warning)
as.integer(var2)  # 3
as.numeric(var4)  # 0

# Section 3: Basic Math

# Question 10
sqrt(144)        # 12
2^10            # 1024
log(100)        # 4.60517
sin(pi/2)       # 1

# Question 11 
numbers <- c(5, 12, 8, 23, 15, 7, 19)
mean(numbers)   # 12.71429
median(numbers) # 12
sum(numbers)    # 89
min(numbers)    # 5
max(numbers)    # 23

# Question 12
2 * pi * 5      # 31.41593
abs(-23.7)      # 23.7
factorial(6)    # 720

# Question 13
vec1 <- c(4, 7, 2, 9, 3)
vec2 <- c(6, 1, 8, 5, 10)
vec1 + vec2     # 10 8 10 14 13
vec1 * vec2     # 24 7 16 45 30
sum(vec1 * vec2) # 122
vresult <- vec1 > vec2     # FALSE TRUE FALSE TRUE FALSE
print(vresult)

# Question 14
round(3.14159, 2)  # 3.14
ceiling(5.2)       # 6
floor(7.9)         # 7
17 %% 5            # 2

# Question 15 
seq1 <- seq(1, 20, by = 2)  # 1 3 5 7 9 11 13 15 17 19
sum(seq1)          # 100
prod(seq1[1:5])    # 1 * 3 * 5 * 7 * 9 = 945

# Section 4: Combined Problems

# Question 16
prices <- c(12.99, 8.50, 24.75, 15.00, 9.99)
discounted <- prices * 0.9
discounted_rounded <- round(discounted, 2)
total <- sum(discounted_rounded)

# 1. Create a table with the prices
store_data <- data.frame(prices = c(12.99, 8.50, 24.75, 15.00, 9.99))

# 2. Add a new column for the discounted prices
store_data$discounted <- round(store_data$prices * 0.9, 2)

# 3. Sum the new column
total_cost <- sum(store_data$discounted)
print(total_cost)
print(store_data)

# ------------
total_cost <- sum(round(c(12.99, 8.50, 24.75, 15.00, 9.99) * 0.9, 2))

# ------------
# Process everything in a single, clean pipeline
total_cost <- c(12.99, 8.50, 24.75, 15.00, 9.99) |> 
  (\(x) x * 0.9)() |> # `*`(0.9)
  round(2) |> 
  #sum()
  
# Print the final result
print(total_cost)

"""
(\(x) x * 0.9)         ( )
  └─────┬──────┘         └─┬┘
   The Function     Execute It Right Now!
"""


# Question 17
"""
The specialty of %/% is that it converts a continuous count into fixed blocks 
or categories. It ignores fractional progress.

You will see %/% used anytime you need to convert a large number of units 
into larger groupings like time, packaging, or grids.
"""
135 %/% 60   # Result: 2 (hours)
135 %% 60    # Result: 15 (minutes leftover)
# Together, it tells you 135 minutes is 2 hours and 15 minutes!

"""
You have 47 eggs. Egg cartons hold 12 eggs. How many full cartons can you pack
"""
47 %/% 12   # Result: 3 (You can fill 3 complete cartons)
47 %% 12    # Result: 11 (You have 11 loose eggs left over)


# Question 19
months <- c("January", "February", "March")
class(months)   # "character"
length(months)  # 3
months[2]       # "February"


# Question 20
age_input <- readline("Enter your age: ")
age_numeric <- as.numeric(age_input)
age_days <- age_numeric * 365.25
cat("You are approximately", age_days, "days old!\n")







