#!/usr/bin/env bash

# Count files in the current directory
count_files() {
    count=$(find . -maxdepth 1 -type f | wc -l)
}

# Ask the user for a guess
get_guess() {
    read -p "Guess how many files are in this directory: " guess
}

# Check whether the guess is correct
check_guess() {
    if (( guess == count )); then
        echo "Congratulations! Your guess is correct!"
    elif (( guess > count )); then
        echo "Too high! Try again."
    else
        echo "Too low! Try again."
    fi
}

# Welcome message
echo "================================"
echo "Welcome to the Guessing Game!"
echo "================================"
echo ""
echo "Try to guess the number of files"
echo "in the current directory."
echo ""

# Initialize variables
count_files
guess=-1

# Main game loop
while (( guess != count ))
do
    get_guess
    check_guess
done

# Goodbye message
echo ""
echo "Thanks for playing!"
