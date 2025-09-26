#!/usr/bin/env bash
# guessinggame.sh
# A script that asks the user to guess the number of files in the current directory

# Function to get the number of files
function file_count {
  # count only regular files
  echo $(ls -1 | wc -l)
}

# Store the correct number of files
correct=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
read guess

# Main loop
while [[ $guess -ne $correct ]]
do
  if [[ $guess -gt $correct ]]
  then
    echo "Your guess is too high. Try again:"
  else
    echo "Your guess is too low. Try again:"
  fi
  read guess
done

echo "Congratulations! You guessed correctly!"
echo "There are $correct files in the current directory."
