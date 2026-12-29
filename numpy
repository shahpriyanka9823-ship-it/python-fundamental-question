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



Project 2: Sales Data Analysis System Using NumPy
