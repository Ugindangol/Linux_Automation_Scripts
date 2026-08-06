#!/bin/bash
# ==========================================================
# Script Name : main.sh
# Description : Main Menu
#               backup.sh, file_manager.sh, ra systeminfo.sh
#               teenai lai eutai central menu bata call garna
#               milne.
# Project      : Linux_Automation_Scripts (OS Lab - Track 1)
# ==========================================================

# Script chalirakheko folder ko path pattaune
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_header() {
    clear
    echo "============================================================"
    echo "                LINUX AUTOMATION SCRIPTS"
    echo "============================================================"
    echo
    echo "                     MAIN MENU"
    echo
    echo "============================================================"
}

while true
do
    show_header
    echo "  [1] File Backup System"
    echo "  [2] File Manager"
    echo "  [3] System Information Reporter"
    echo "  [4] Exit"
    echo "============================================================"
    read -p "Enter your choice (1-4): " choice

    case $choice in
        1)
            bash "$DIR/backup.sh"
            ;;
        2)
            bash "$DIR/file_manager.sh"
            ;;
        3)
            bash "$DIR/systeminfo.sh"
            ;;
        4)
            clear
            echo
            echo "============================================================"
            echo "     Thank you for using Linux Automation Scripts"
            echo "                     Goodbye!"
            echo "============================================================"
            echo
            exit 0
            ;;
        *)
            echo
            echo "Invalid choice! Please enter 1, 2, 3 or 4."
            sleep 1
            ;;
    esac

    echo
    read -p "Press Enter to return to Main Menu..." dummy
done