
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number of files
number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Ask the user for the first guess
read -p "Enter your guess: " guess

# Continue until the correct answer is found
while [[ $guess -ne $number_of_files ]]
do
    if [[ $guess -lt $number_of_files ]]
    then
        echo "Your guess is too low. Try again!"
    else
        echo "Your guess is too high. Try again!"
    fi

    read -p "Enter your guess: " guess
done

# Congratulate the user
echo "Congratulations! You guessed the correct number!"
echo "There are $number_of_files files in this directory."