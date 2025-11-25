#!/bin/bash

# As a command line argument, we want the name of the project
if [ -z "$1" ]; then
    echo "Usage: $0 <project name>"
    exit 1
fi

PROJECT_NAME="$1"

FOLDERS=(
    "$PROJECT_NAME/src"
    "$PROJECT_NAME/docs"
    "$PROJECT_NAME/test"
    "$PROJECT_NAME/config"
    "$PROJECT_NAME/scripts"
    "$PROJECT_NAME/build"
    "$PROJECT_NAME/assests"
)

for folder in "${FOLDERS[@]}"; do
    #echo $folder
    mkdir -p $folder
done
