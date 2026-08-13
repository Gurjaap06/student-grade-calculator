#!/bin/bash

REPORT_FILE="grade_records.txt"

pause_program() {
    echo
    read -p "Press Enter to return to the main menu..." unused
}

get_letter_grade() {
    local average=$1

    if [ "$average" -ge 90 ]; then
        letter_grade="A+"
    elif [ "$average" -ge 80 ]; then
        letter_grade="A"
    elif [ "$average" -ge 70 ]; then
        letter_grade="B"
    elif [ "$average" -ge 60 ]; then
        letter_grade="C"
    elif [ "$average" -ge 50 ]; then
        letter_grade="D"
    else
        letter_grade="F"
    fi
}

calculate_grade() {
    echo

    while true
    do
        read -p "Enter student name: " student_name

        if [ -n "$student_name" ]; then
            break
        else
            echo "Student name cannot be empty."
        fi
    done

    while true
    do
        read -p "Enter number of subjects (1 to 5): " subject_count

        if [[ "$subject_count" =~ ^[0-9]+$ ]] &&
           [ "$subject_count" -ge 1 ] &&
           [ "$subject_count" -le 5 ]; then
            break
        else
            echo "Invalid input. Enter a whole number from 1 to 5."
        fi
    done

    total=0
    highest_grade=-1
    lowest_grade=101
    subject_details=""

    for ((i=1; i<=subject_count; i++))
    do
        echo

        while true
        do
            read -p "Enter subject $i name: " subject_name

            if [ -n "$subject_name" ]; then
                break
            else
                echo "Subject name cannot be empty."
            fi
        done

        while true
        do
            read -p "Enter $subject_name grade (0 to 100): " grade

            if [[ "$grade" =~ ^[0-9]+$ ]] &&
               [ "$grade" -ge 0 ] &&
               [ "$grade" -le 100 ]; then
                break
            else
                echo "Invalid input. Enter a whole number from 0 to 100."
            fi
        done

        total=$((total + grade))

        if [ "$grade" -gt "$highest_grade" ]; then
            highest_grade=$grade
        fi

        if [ "$grade" -lt "$lowest_grade" ]; then
            lowest_grade=$grade
        fi

        subject_details+="$subject_name: $grade%"$'\n'
    done

    maximum_total=$((subject_count * 100))
    average=$((total / subject_count))

    get_letter_grade "$average"

    if [ "$average" -ge 50 ]; then
        status="Pass"
    else
        status="Fail"
    fi

    echo
    echo "----- Grade Summary -----"
    echo "Student Name: $student_name"
    printf "%s" "$subject_details"
    echo "Total Marks: $total/$maximum_total"
    echo "Average: $average%"
    echo "Highest Grade: $highest_grade%"
    echo "Lowest Grade: $lowest_grade%"
    echo "Letter Grade: $letter_grade"
    echo "Status: $status"
    echo "-------------------------"

    {
        echo "Date: $(date '+%Y-%m-%d %H:%M')"
        echo "Student Name: $student_name"
        printf "%s" "$subject_details"
        echo "Total Marks: $total/$maximum_total"
        echo "Average: $average%"
        echo "Highest Grade: $highest_grade%"
        echo "Lowest Grade: $lowest_grade%"
        echo "Letter Grade: $letter_grade"
        echo "Status: $status"
        echo "-------------------------"
    } >> "$REPORT_FILE"

    echo "Result saved to $REPORT_FILE."

    pause_program
}

view_records() {
    echo
    echo "===== Saved Grade Records ====="

    if [ -s "$REPORT_FILE" ]; then
        cat "$REPORT_FILE"
    else
        echo "No grade records have been saved."
    fi

    pause_program
}

clear_records() {
    echo

    if [ ! -s "$REPORT_FILE" ]; then
        echo "No grade records are available to clear."
        pause_program
        return
    fi

    read -p "Clear all saved records? (y/n): " answer

    case "$answer" in
        y|Y)
            > "$REPORT_FILE"
            echo "All saved grade records were cleared."
            ;;
        *)
            echo "Records were not cleared."
            ;;
    esac

    pause_program
}

while true
do
    clear

    echo "===== Student Grade Calculator ====="
    echo "1. Calculate Student Grade"
    echo "2. View Saved Grade Records"
    echo "3. Clear Saved Grade Records"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case "$choice" in
        1)
            calculate_grade
            ;;
        2)
            view_records
            ;;
        3)
            clear_records
            ;;
        4)
            echo "Program ended."
            exit 0
            ;;
        *)
            echo "Invalid choice. Enter a number from 1 to 4."
            pause_program
            ;;
    esac
done
