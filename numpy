#Project 1: Student Marks Analysis System Using NumPy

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
