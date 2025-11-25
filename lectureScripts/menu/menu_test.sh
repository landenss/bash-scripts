#!/bin/bash

#3 option menu
#option 1:
#option 2:
#option 3:

STATE=1

#print menu function
print_menu(){
    clear
    echo "=== My Menu ==="
    echo

    if [[ $STATE -eq 1 ]]; then
        echo "> Option 1"
    else
        echo "  Option 1"
    fi

    if [[ $STATE -eq 2 ]]; then
        echo "> Option 2"
    else
        echo "  Option 2"
    fi

    if [[ $STATE -eq 3 ]]; then
        echo "> Exit"
    else
        echo "  Exit"
    fi
    echo
    echo "Use the up and down arrows to select and enter key to confirm"
}

option_1(){
    clear
    echo "=== Option 1 Menu ==="
    echo
    echo "Press any key to go back to main menu"

    read -rsn1
}

option_2(){
    clear
    echo "=== Option 2 Menu ==="
    echo
    echo "Press any key to go back to main menu"

    read -rsn1
}

while true; do
    print_menu

    #-r: raw input
    #-s: silent
    #-n1: read 1 character
    read -rsn1 key

    case "$key" in
        $'\x1b')
            read -rsn2 -t 0.1 keyseq
            case "$keyseq" in
                '[A') #up
                    ((STATE--))
                    if (( STATE < 1)); then
                        STATE=3
                    fi
                    ;;
                '[B') #down
                    ((STATE++))
                    if (( STATE > 3)); then
                        STATE=1
                    fi
                    ;;
            esac
            ;;
        "") #enter key
            case "$STATE" in
                1)
                    option_1
                    ;;
                2)
                    option_2
                    ;;
                3)
                    clear
                    echo "Exit"
                    exit 0
                    ;;
            esac
            ;;
    esac
done
