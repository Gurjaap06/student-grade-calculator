# Student Grade Calculator

A Bash shell scripting project created for **CPAN 133 – Operating Systems**.

The Student Grade Calculator allows users to enter grades for multiple subjects and automatically calculates the student's total marks, average, highest grade, lowest grade, letter grade, and pass/fail status.

## Features

* Enter a student name
* Enter grades for 1–5 subjects
* Calculate total marks
* Calculate average grade
* Find highest and lowest grades
* Calculate letter grade
* Determine pass/fail status
* Validate user input
* Save grade records to a text file
* View saved grade records
* Clear saved records
* Menu-driven interface

## Menu

```text
===== Student Grade Calculator =====
1. Calculate Student Grade
2. View Saved Grade Records
3. Clear Saved Grade Records
4. Exit
```

## Files

* `student_grade_calculator.sh` – Main Bash application
* `grade_records.txt` – Stores saved student grade records and is created automatically when needed

## How to Run

Give the script execute permission:

```bash
chmod u+x student_grade_calculator.sh
```

Run the program:

```bash
./student_grade_calculator.sh
```

## Grade Scale

* 90–100: A+
* 80–89: A
* 70–79: B
* 60–69: C
* 50–59: D
* Below 50: F

A grade of **50% or higher is Pass**.

## Technologies and Concepts Used

* Bash Shell Scripting
* Variables
* Functions
* `if / elif / else`
* `while` loops
* `for` loops
* `case` statements
* Arithmetic operations
* Input validation
* File handling and redirection
* Linux commands

## Team Members

* **Gurjaap Singh** – Team Lead
* **Mohammad Jawad Anwari** – Team Member

## Course

**CPAN 133 – Operating Systems**
Summer 2026
