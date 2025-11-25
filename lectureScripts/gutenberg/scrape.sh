#!/bin/bash

# Scrape books from project gutenberg

START="*** START OF THE PROJECT GUTENBERG EBOOK"
START="*** END OF THE PROJECT GUTENBERG EBOOK"
ROOT=https://www.gutenberg.org/cache/epub/
REMOVE="The Project Gutenberg eBook of "

mkdir -p books

for i in 3
do
    wget -O data.txt $ROOT$i/pg$i.txt
    echo $ROOT$i/pg$i.txt
    # $? is the exit code for the previous command
    if [ $? -ne 0 ]; then
        echo "Error  downloading book $i"
        continue
    fi
    FIRST=$(grep -Fn "$START" data.txt | cut -f1  -d:)
    TITLE=$(head -n1 data.txt)

    sed -i "1,${FIRST}d" data.txt

    LAST=$(grep -Fn "$END" data.txt | cut -f1  -d:)

    sed -i "${LAST},\$d" data.txt

    TITLE="${TITLE//$REMOVE/}"
    echo $TITLE
    FILENAME=$(echo "${TITLE// /_}" | sed -e "s/[^A-Za-z0-9._-]//g" | cut -c1-50)
    echo $FILENAME

    mv data.txt books/$FILENAME.txt
done
