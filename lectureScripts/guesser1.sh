#!/bin/bash

NUMBER=$(( RANDOM % 10 + 1 ))
GUESS=0

echo "Guess a number between 1 and 10: "
while [ $GUESS -ne $NUMBER ]; do
    read -p "Enter your guess: " GUESS
    if [ $GUESS -lt $NUMBER ]; then
        echo "Too Low!"
    elif [ $GUESS -gt $NUMBER ]; then
        echo "Too High"
    else
        echo "Correct!"
    fi
done
