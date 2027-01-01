# One-dimensional array

import numpy as np
numbers = np.array([10, 20, 30, 40, 50])
print(numbers)


# Two-dimensional array
import numpy as np
numbers = np.array([
    [10, 20, 30],
    [40, 50, 60]
])
print(numbers)



# Using NumPy Functions
import numpy as np
a = np.array([10, 20, 30, 40, 50])
print("Array:", a)
print("Maximum:", np.max(a))
print("Minimum:", np.min(a))
print("Average:", np.mean(a))
print("Sum:", np.sum(a))


# Mathematical Operations in NumPy
import numpy as np

a = np.array([10, 20, 30])
b = np.array([5, 10, 15])

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)


# Array Indexing and Slicing
import numpy as np

a = np.array([10, 20, 30, 40, 50])

print(a[0])
print(a[2])
print(a[1:4])



# 1.Student Marks Analysis System Using NumPy

## Project Description

This project is a Student Marks Analysis System developed using Python and NumPy.

It helps manage and analyse student academic performance by calculating total marks, average marks, highest marks, lowest marks, and identifying passed and failed students.

## Objectives

- Learn how to create NumPy arrays.
- Store student names and marks.
- Calculate total and average marks.
- Identify the highest and lowest marks.
- Analyse student academic performance.
- Understand NumPy mathematical and statistical functions.

## Project Features

**1. Display Student Records**

Displays student names, subject-wise marks, total marks, and average marks.

**2. Calculate Total Marks**

Calculates the total marks obtained by each student in five subjects.

**3. Calculate Average Marks**

Calculates the average marks of each student.

**4. Find Highest Marks**

Identifies the highest individual mark among all students.

**5. Find Lowest Marks**

Identifies the lowest individual mark among all students.

**6. Display Passed Students**

Displays students whose average marks are 40 or above.

**7. Display Failed Students**

Displays students whose average marks are below 40.

**8. Display Class Performance**

Displays the overall class average, highest average, lowest average, total students, passed students, and failed students.

## Technologies Used

- Python
- NumPy
- VS Code

## Installation

Install NumPy using the following command:

```bash
pip install numpy
```

## How to Run the Project

**Step 1:** Download or clone this repository.

**Step 2:** Open the project folder in VS Code.

**Step 3:** Open the terminal.

**Step 4:** Run the following command:

```bash
python student_marks_analysis.py
```

**Step 5:** Select an option from the menu to analyse student marks.

## Sample Student Records

| Student | Total Marks | Average |
|---|---:|---:|
| Ram | 400 | 80 |
| Sita | 350 | 70 |
| Hari | 250 | 50 |
| Gita | 450 | 90 |
| Shyam | 175 | 35 |

## Expected Results

- Total Students: 5
- Passed Students: 4
- Failed Students: 1
- Highest Average: 90
- Lowest Average: 35
- Class Average: 65

## NumPy Functions Used

- `np.array()` - Creates NumPy arrays.
- `np.sum()` - Calculates total marks.
- `np.mean()` - Calculates average marks.
- `np.max()` - Finds the maximum value.
- `np.min()` - Finds the minimum value.

## Learning Outcomes

After completing this project, I learned:

- Creating and managing NumPy arrays.
- Working with one-dimensional and two-dimensional arrays.
- Performing mathematical calculations using NumPy.
- Using array indexing and slicing.
- Applying conditional statements and loops.
- Analysing student performance using numerical data.

## Project Structure

```text
Student-Marks-Analysis-Using-NumPy/
│
├── student_marks_analysis.py
│
└── README.md
```

## Author

Created as a Python for Data Analysis learning project.


import numpy as np

# Student information
students = np.array([
    "Ram",
    "Sita",
    "Hari",
    "Gita",
    "Shyam"
])

# Student marks in 5 subjects
marks = np.array([
    [80, 75, 90, 85, 70],
    [65, 70, 60, 75, 80],
    [45, 50, 55, 40, 60],
    [90, 95, 85, 92, 88],
    [30, 35, 40, 25, 45]
])

# Calculate total marks
total = np.sum(marks, axis=1)

# Calculate average marks
average = np.mean(marks, axis=1)

# Display menu
while True:

    print("\n================================")
    print("   STUDENT MARKS ANALYSIS SYSTEM")
    print("================================")

    print("1. Display Student Records")
    print("2. Calculate Total Marks")
    print("3. Calculate Average Marks")
    print("4. Find Highest Marks")
    print("5. Find Lowest Marks")
    print("6. Display Passed Students")
    print("7. Display Failed Students")
    print("8. Display Class Performance")
    print("9. Exit")

    choice = input("\nEnter your choice: ")

    if choice == "1":

        print("\nStudent Records")

        for i in range(len(students)):
            print(
                students[i],
                "Marks:", marks[i],
                "Total:", total[i],
                "Average:", round(average[i], 2)
            )

    elif choice == "2":

        print("\nTotal Marks")

        for i in range(len(students)):
            print(students[i], ":", total[i])

    elif choice == "3":

        print("\nAverage Marks")

        for i in range(len(students)):
            print(students[i], ":", round(average[i], 2))

    elif choice == "4":

        highest = np.max(marks)

        print("\nHighest Marks:", highest)

    elif choice == "5":

        lowest = np.min(marks)

        print("\nLowest Marks:", lowest)

    elif choice == "6":

        print("\nPassed Students")

        passed = average >= 40

        for i in range(len(students)):

            if passed[i]:
                print(students[i], "-", round(average[i], 2))

    elif choice == "7":

        print("\nFailed Students")

        failed = average < 40

        for i in range(len(students)):

            if failed[i]:
                print(students[i], "-", round(average[i], 2))

    elif choice == "8":

        print("\nClass Performance")

        print("Class Average:", round(np.mean(average), 2))
        print("Highest Average:", np.max(average))
        print("Lowest Average:", np.min(average))

        print("Total Students:", len(students))
        print("Passed Students:", np.sum(average >= 40))
        print("Failed Students:", np.sum(average < 40))

    elif choice == "9":

        print("\nThank you for using the system!")
        break

    else:

        print("\nInvalid choice! Please try again.")




# 2.Sales Data Analysis System Using NumPy

## Project Description

This project is a Sales Data Analysis System developed using Python and NumPy.

It helps analyse product sales, calculate total revenue, identify the highest and lowest sales days, and find the best-selling products.

## Objectives

- Learn NumPy arrays.
- Analyse daily sales data.
- Calculate total and average sales.
- Identify the best-selling product.
- Generate an overall sales report.

## Project Features

**1. Display All Sales Records**

Displays all product sales for seven days.

**2. Calculate Total Sales**

Calculates the total sales of each product and overall revenue.

**3. Calculate Average Daily Sales**

Finds the average sales per day.

**4. Find Highest Sales Day**

Identifies the day with the highest sales.

**5. Find Lowest Sales Day**

Identifies the day with the lowest sales.

**6. Display Product-Wise Sales**

Displays total sales of each product.

**7. Find Best-Selling Product**

Identifies the product generating the highest revenue.

**8. Display Overall Sales Report**

Displays the complete sales analysis.

## Technologies Used

- Python
- NumPy
- VS Code

## Installation

Install NumPy using:

```bash
pip install numpy
```

## How to Run the Project

1. Download or clone this repository.
2. Open the project folder in VS Code.
3. Open the terminal.
4. Run the following command:

```bash
python sales_analysis.py
```

## Project Structure

```text
Sales-Data-Analysis-Using-NumPy/
│
├── sales_analysis.py
└── README.md
```

## Expected Results

- Total Revenue: Rs. 773,300
- Average Daily Sales: Rs. 110,471.43
- Highest Sales Day: Sunday
- Best-Selling Product: Laptop

## Learning Outcomes

After completing this project, I learned:

- NumPy array creation.
- Array indexing and operations.
- Mathematical calculations using NumPy.
- Data analysis using Python.
- Using loops and conditional statements.

## Author

Created as a Python for Data Analysis learning project.



import numpy as np

# Product names
products = np.array([
    "Laptop",
    "Mobile",
    "Headphones",
    "Keyboard",
    "Mouse"
])

# Daily sales for 7 days
# Each row represents one product
sales = np.array([
    [50000, 45000, 55000, 60000, 48000, 52000, 58000],
    [30000, 35000, 32000, 40000, 38000, 42000, 45000],
    [5000, 6000, 4500, 7000, 6500, 8000, 7500],
    [3000, 3500, 4000, 3200, 4500, 5000, 4800],
    [1500, 2000, 1800, 2500, 2200, 3000, 2800]
])

days = np.array([
    "Monday", "Tuesday", "Wednesday",
    "Thursday", "Friday", "Saturday", "Sunday"
])

# Calculate total sales of each product
product_total = np.sum(sales, axis=1)

# Calculate daily total sales
daily_total = np.sum(sales, axis=0)

# Calculate average daily sales
average_sales = np.mean(daily_total)

# Main menu
while True:

    print("\n================================")
    print("       SALES ANALYSIS SYSTEM")
    print("================================")

    print("1. Display All Sales Records")
    print("2. Calculate Total Sales")
    print("3. Calculate Average Daily Sales")
    print("4. Find Highest Sales Day")
    print("5. Find Lowest Sales Day")
    print("6. Display Product-Wise Sales")
    print("7. Find Best-Selling Product")
    print("8. Display Overall Sales Report")
    print("9. Exit")

    choice = input("\nEnter your choice: ")

    # Option 1
    if choice == "1":

        print("\nAll Sales Records")

        print("Product", end="\t")

        for day in days:
            print(day, end="\t")

        print()

        for i in range(len(products)):

            print(products[i], end="\t")

            for j in range(len(days)):
                print(sales[i][j], end="\t")

            print()

    # Option 2
    elif choice == "2":

        print("\nTotal Sales")

        for i in range(len(products)):
            print(products[i], ":", product_total[i])

        print("Grand Total:", np.sum(sales))

    # Option 3
    elif choice == "3":

        print("\nAverage Daily Sales:", round(average_sales, 2))

    # Option 4
    elif choice == "4":

        highest = np.argmax(daily_total)

        print("\nHighest Sales Day:", days[highest])
        print("Sales Amount:", daily_total[highest])

    # Option 5
    elif choice == "5":

        lowest = np.argmin(daily_total)

        print("\nLowest Sales Day:", days[lowest])
        print("Sales Amount:", daily_total[lowest])

    # Option 6
    elif choice == "6":

        print("\nProduct-Wise Sales")

        for i in range(len(products)):
            print(products[i], ":", product_total[i])

    # Option 7
    elif choice == "7":

        best = np.argmax(product_total)

        print("\nBest-Selling Product:", products[best])
        print("Total Sales:", product_total[best])

    # Option 8
    elif choice == "8":

        print("\n========== OVERALL SALES REPORT ==========")

        print("Total Revenue:", np.sum(sales))
        print("Average Daily Sales:", round(average_sales, 2))

        print("Highest Sales:", np.max(daily_total))
        print("Lowest Sales:", np.min(daily_total))

        best = np.argmax(product_total)

        print("Best-Selling Product:", products[best])

        print("\nDaily Sales Summary:")

        for i in range(len(days)):
            print(days[i], ":", daily_total[i])

    # Option 9
    elif choice == "9":

        print("\nThank you for using Sales Analysis System!")
        break

    else:

        print("\nInvalid choice! Please enter 1 to 9.")





#  NumPy Arrays – Important NumPy Functions

## 📌 Introduction

NumPy (Numerical Python) is a Python library used for numerical computing and data analysis. It provides powerful array objects and functions to perform mathematical operations efficiently.

In this project, I practiced 10 important NumPy array functions with Python examples.

## 🛠️ Installation

Install NumPy using pip:

```bash
pip install numpy
```

Import NumPy:

```python
import numpy as np
```

## 📚 Topics Covered

### 1. `np.array()`
Creates a NumPy array from a Python list.

### 2. `np.zeros()`
Creates an array filled with zeros.

### 3. `np.ones()`
Creates an array filled with ones.

### 4. `np.arange()`
Generates a sequence of numbers within a specified range.

### 5. `np.linspace()`
Generates evenly spaced numbers between two values.

### 6. `np.reshape()`
Changes the shape of an array without changing its elements.

### 7. `np.max()`
Finds the maximum value in an array.

### 8. `np.min()`
Finds the minimum value in an array.

### 9. `np.sum()`
Calculates the sum of all array elements.

### 10. `np.mean()`
Calculates the average of array elements.



## 💻 Example Programs

**1. Creating a NumPy Array**

```python
import numpy as np

arr = np.array([10, 20, 30, 40, 50])
print(arr)
```



**2. Creating an Array of Zeros**

```python
arr = np.zeros(5)
print(arr)
```



**3. Creating an Array of Ones**

```python
arr = np.ones(5)
print(arr)
```



**4. Generating a Sequence Using arange()**

```python
arr = np.arange(1, 11)
print(arr)
```



**5. Generating Evenly Spaced Numbers**

```python
arr = np.linspace(1, 10, 5)
print(arr)
```



**6. Reshaping an Array**

```python
arr = np.array([1, 2, 3, 4, 5, 6])
new_arr = arr.reshape(2, 3)

print(new_arr)
```




**7. Finding Maximum Value**

```python
arr = np.array([10, 20, 50, 30, 40])
print(np.max(arr))
```




**8. Finding Minimum Value**

```python
arr = np.array([10, 20, 50, 30, 40])
print(np.min(arr))
```



**9. Calculating Sum**

```python
arr = np.array([10, 20, 30, 40, 50])
print(np.sum(arr))
```



**10. Calculating Average**

```python
arr = np.array([10, 20, 30, 40, 50])
print(np.mean(arr))
```

## 📂 Project Structure

```text
NumPy-Arrays/
│
├── numpy_array.py
└── README.md
```

## 🎯 Learning Objectives
- Understand NumPy arrays.
- Learn how to create 1D and 2D arrays.
- Practice important NumPy functions.
- Perform mathematical operations on arrays.
- Understand array reshaping and numerical analysis.


## 🚀 What I Learned
Through this practice, I learned how to create NumPy arrays, generate numerical sequences, reshape arrays, and perform basic mathematical operations using NumPy.


## 🧑‍💻 Technologies Used
- Python
- NumPy
- VS Code


        

Program 1: NumPy Array Creation and Basic Operations
import numpy as np

# Creating an array
numbers = np.array([10, 20, 30, 40, 50])

print("Original Array:", numbers)

# Creating an array of zeros
zeros = np.zeros(5)
print("Zeros Array:", zeros)

# Creating an array of ones
ones = np.ones(5)
print("Ones Array:", ones)




Program 2: Number Sequence Generator
import numpy as np

# Generate numbers from 1 to 20
numbers = np.arange(1, 21)

print("Number Sequence:", numbers)

# Generate even numbers
even = np.arange(2, 21, 2)

print("Even Numbers:", even)

# Generate 5 evenly spaced numbers
values = np.linspace(1, 100, 5)

print("Evenly Spaced Numbers:", values)




Program 3: Array Reshaping and Matrix Creation
import numpy as np

# Create a 1D array
arr = np.array([1, 2, 3, 4, 5, 6, 7, 8, 9])

print("Original Array:")
print(arr)

# Convert 1D array into 2D array
matrix = arr.reshape(3, 3)

print("\nReshaped 3x3 Matrix:")
print(matrix)

# Create a zero matrix
zero_matrix = np.zeros((2, 2))

print("\nZero Matrix:")
print(zero_matrix)

# Create a one matrix
one_matrix = np.ones((2, 2))

print("\nOne Matrix:")
print(one_matrix)




Program 4: Student Marks Analyzer
import numpy as np

# Student marks
marks = np.array([75, 85, 90, 65, 80, 95, 70, 88])

# Calculate results
highest = np.max(marks)
lowest = np.min(marks)
total = np.sum(marks)
average = np.mean(marks)

# Display results
print("Student Marks:", marks)

print("Highest Marks:", highest)
print("Lowest Marks:", lowest)
print("Total Marks:", total)
print("Average Marks:", average)





Program 5: Sales Data Analysis System
import numpy as np

# Create weekly sales data
sales = np.array([1200, 1500, 1800, 1000, 2000, 2500, 2200])

print("Weekly Sales:", sales)

# Create zero and one arrays
print("\nZero Array:", np.zeros(7))
print("One Array:", np.ones(7))

# Generate number sequence
days = np.arange(1, 8)

print("\nDays:", days)

# Generate evenly spaced values
targets = np.linspace(1000, 3000, 5)

print("Sales Targets:", targets)

# Reshape sales into a 2D array
matrix = sales.reshape(1, 7)

print("\nSales Matrix:")
print(matrix)

# Analyze sales
print("\nSales Analysis")

print("Highest Sales:", np.max(sales))
print("Lowest Sales:", np.min(sales))
print("Total Sales:", np.sum(sales))
print("Average Sales:", np.mean(sales))
