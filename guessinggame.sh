
#!/bin/bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)

echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess
    guess=${guess%$'\r'}

    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    if [[ $guess -eq $correct ]]; then
        echo "Congratulations! You guessed correctly!"
        break
    elif [[ $guess -lt $correct ]]; then
        echo "Too low! Try again."
    else
        echo "Too high! Try again."
    fi
done
