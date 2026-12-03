function count_files {
    ls -1 | wc -l
}

function get_guess {
    local input
    while true
    do
        read -p "Your guess: " input
        if [[ $input =~ ^[0-9]+$ ]]
        then
            guess=$((10#$input))
            return
        fi
        echo "Please enter a whole number!"
    done
}

actual=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $actual ]]
do
    get_guess
    if [[ $guess -lt $actual ]]
    then
        echo "Too low! Try again!"
    elif [[ $guess -gt $actual ]]
    then
        echo "Too high! Try again!"
    else
        echo "Congratulations! You guessed correctly: there are $actual files!"
    fi
done