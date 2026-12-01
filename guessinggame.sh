count_files() {
    find . -maxdepth 1 -type f -exec printf '.' \; | wc -c
}

answer=$(count_files | tr -d '[:space:]')
echo "How many files are in the current directory?"

while true; do
    read -r -p "Enter your guess: " guess || exit 1
    guess=${guess%$'\r'}

    if [[ -z $guess || $guess == *[!0-9]* ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi

    while [[ $guess == 0* && ${#guess} -gt 1 ]]; do
        guess=${guess#0}
    done

    if [[ $guess == "$answer" ]]; then
        echo "Congratulations! You guessed correctly!"
        break
    elif [[ ${#guess} -gt ${#answer} ]] || (( 10#$guess > answer )); then
        echo "Too high! Try again."
    else
        echo "Too low! Try again."
    fi
done
