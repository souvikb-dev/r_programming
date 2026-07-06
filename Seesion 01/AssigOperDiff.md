# Assignment Operators in R: `<-` vs `=`

---

# Table of Contents

1. Introduction
2. What is an Assignment Operator?
3. The `<-` Operator
4. The `=` Operator
5. Are They the Same?
6. Key Differences
7. Examples
8. Common Mistakes
9. Best Practices
10. Interview & Viva Questions
11. Summary
12. Practice Questions

---

# 1. Introduction

Programming is all about **storing information**.

Whenever we want to store a value in a variable, we use an **assignment operator**.

For example,

```r
age <- 20
```

This means:

> Store the value **20** inside the variable **age**.

R provides **two ways** to assign values:

- `<-`
- `=`

Although both can assign values, they are **not identical in every situation**.

---

# 2. What is an Assignment Operator?

An assignment operator stores a value into a variable.

General syntax:

```r
variable <- value
```

Example:

```r
marks <- 95
```

Memory representation:

```
marks
  │
  ▼
 95
```

---

# 3. The `<-` Operator

The `<-` operator is the **traditional assignment operator** in R.

It is the operator recommended by:

- R Core Team
- Tidyverse Style Guide
- Google R Style Guide
- Most universities and industries

### Syntax

```r
variable <- value
```

Example

```r
name <- "Souvik"
age <- 20
cgpa <- 8.6

print(name)
print(age)
print(cgpa)
```

Output

```
[1] "Souvik"
[1] 20
[1] 8.6
```

---

## Reading `<-`

Read this as

> "gets"

Example

```r
x <- 10
```

Read as

> "x gets 10."

---

## Why use `<-`?

It clearly indicates

> "This is an assignment."

There is no confusion with mathematical equality.

---

# 4. The `=` Operator

The equal sign (`=`) can also assign values.

Example

```r
x = 10
```

Output

```
[1] 10
```

At first glance, this looks exactly the same as

```r
x <- 10
```

For simple assignments, **both produce the same result**.

---

# Example

```r
a <- 5
b = 10

print(a)
print(b)
```

Output

```
[1] 5
[1] 10
```

---

# 5. Are `<-` and `=` Always the Same?

**No.**

They behave differently when used inside functions.

This is the most important difference.

---

# Example 1: Variable Assignment

Using `<-`

```r
x <- 100

print(x)
```

Output

```
100
```

---

Using `=`

```r
x = 100

print(x)
```

Output

```
100
```

Here,

Both are identical.

---

# Example 2: Function Arguments

Consider the `mean()` function.

```r
mean(x = c(2,4,6))
```

Here,

`=` is **NOT** assigning a variable.

Instead,

It is telling the function

```
Use x as this vector.
```

Equivalent to

```r
mean(c(2,4,6))
```

Output

```
4
```

Now check

```r
x
```

Output

```
Error:
object 'x' not found
```

Why?

Because

```
x =
```

inside a function means

> Function argument

NOT

> Variable assignment

---

# Example 3: `<-` Inside a Function

Now try

```r
mean(x <- c(2,4,6))
```

Two things happen.

### Step 1

```r
x <- c(2,4,6)
```

creates a variable.

### Step 2

The same vector is passed to `mean()`.

Output

```
4
```

Now,

```r
x
```

Output

```
2 4 6
```

Notice that

`x` now exists in memory.

---

# Visual Explanation

Using `=`

```
mean(
     x = c(2,4,6)
)
```

```
x
│
Function parameter only
```

No variable is created.

---

Using `<-`

```
mean(
     x <- c(2,4,6)
)
```

```
Variable created
        │
        ▼
x -> 2 4 6

↓

Passed into mean()
```

---

# Another Example

```r
sum(numbers = c(5,10,15))
```

No variable called `numbers` exists.

But

```r
sum(numbers <- c(5,10,15))
```

creates

```r
numbers
```

Output

```
5 10 15
```

---

# 6. Key Differences

| Feature | `<-` | `=` |
|----------|------|------|
| Assign values | ✅ Yes | ✅ Yes |
| Recommended for variables | ✅ Yes | ❌ No |
| Used for function arguments | ❌ No | ✅ Yes |
| Traditional R syntax | ✅ Yes | ❌ No |
| Improves readability | ✅ Yes | ⚠ Sometimes |
| Preferred in industry | ✅ Yes | ❌ Usually not |

---

# 7. Why Does R Have `<-`?

R is derived from the **S Programming Language**.

The S language introduced

```
<-
```

to clearly distinguish

- assignment
- equality

This tradition continues today.

---

# 8. Best Practice

The standard coding style is

```r
student <- "Rahul"
marks <- 95
average <- 87
```

When calling functions,

use `=`.

Example

```r
plot(
    x = c(1,2,3),
    y = c(2,5,8),
    col = "blue",
    pch = 19,
    main = "Scatter Plot"
)
```

Notice

Variables use

```r
<-
```

Function arguments use

```r
=
```

This makes code much easier to read.

---

# 9. Common Beginner Mistakes

## Mistake 1

```r
plot(
x <- 1:10,
y <- 2:11
)
```

Although this works,

it unnecessarily creates variables.

Better

```r
plot(
x = 1:10,
y = 2:11
)
```

---

## Mistake 2

Using `=` everywhere.

```r
age = 20
marks = 90
name = "John"
```

This works,

but it does not follow the recommended R style.

Better

```r
age <- 20
marks <- 90
name <- "John"
```

---

# 10. Recommended Coding Style

```r
# Variable assignment
student_name <- "Alice"
marks <- 95

# Function arguments
plot(
    x = 1:10,
    y = marks,
    col = "red",
    pch = 19
)
```

This is how most professional R programmers write code.

---

# 11. Comparison Summary

| Situation | Use |
|-----------|-----|
| Assign a variable | `<-` |
| Pass values to a function | `=` |
| Writing production R code | `<-` |
| Following style guides | `<-` |

---

# 12. Interview / Viva Answer

### Question

**What is the difference between `<-` and `=` in R?**

### Answer

> Both `<-` and `=` can assign values to variables in R. However, `<-` is the traditional and recommended assignment operator for creating variables, while `=` is mainly used to specify named arguments in function calls. Using `<-` for assignments and `=` for function parameters improves readability and follows standard R programming conventions.

---

# 13. Quick Revision

| Operator | Purpose |
|----------|---------|
| `<-` | Assign values to variables |
| `=` | Specify function arguments |
| Both assign variables? | Yes |
| Recommended for assignments? | `<-` |
| Recommended inside functions? | `=` |

---

# 14. Memory Trick

Think of it this way:

```
<-  →  "Put this value into the variable."

=   →  "This function parameter has this value."
```

Example

```r
marks <- 90
```

means

```
Store 90 in marks.
```

Example

```r
plot(
x = 1:5,
y = c(2,4,6,8,10)
)
```

means

```
The function parameter x receives 1:5.
The function parameter y receives the vector.
```

---

# 15. Practice Questions

## Question 1

Which operator is recommended for assigning variables?

**Answer**

```r
<-
```

---

## Question 2

Which operator is commonly used for function arguments?

**Answer**

```r
=
```

---

## Question 3

Predict the output

```r
mean(x = c(5,10,15))
x
```

**Answer**

```
15

Error:
object 'x' not found
```

---

## Question 4

Predict the output

```r
mean(x <- c(5,10,15))
x
```

**Answer**

```
10

5 10 15
```

---

# 16. Final Takeaway

✅ Use `<-` when creating variables.

```r
salary <- 50000
```

✅ Use `=` when passing arguments to functions.

```r
plot(
    x = 1:10,
    y = salary,
    col = "blue"
)
```

Following this convention makes your R code:

- Easier to read
- Easier to maintain
- Consistent with professional R programming standards
- Compatible with most R style guides and industry practices

---

> **Golden Rule**
>
> **Use `<-` for assignment.**
>
> **Use `=` for function arguments.**
>
> If you follow this simple rule from the beginning, your R code will be cleaner, more professional, and easier for others to understand.