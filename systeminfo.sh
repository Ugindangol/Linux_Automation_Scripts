#!/bin/bash

# ==========================================================
# Project : System Information Reporter
# Course  : Operating System Lab
# Language: Bash Shell Scripting
# ==========================================================

display_header() {
    clear
    echo "============================================================"
    echo "                LINUX AUTOMATION SCRIPTS"
    echo "============================================================"
    echo
    echo "           Module : System Information Reporter"
    echo
    echo "============================================================"
    echo
}

generate_report() {

    username=$(whoami)
    hostname=$(hostname)
    current_date=$(date)
    os_name=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
    kernel_version=$(uname -r)
    uptime_info=$(uptime -p)

    total_ram=$(free -h | awk '/Mem:/ {print $2}')
    used_ram=$(free -h | awk '/Mem:/ {print $3}')
    free_ram=$(free -h | awk '/Mem:/ {print $4}')

    disk_usage=$(df -h / | awk 'NR==2 {print $3 " / " $2 " (" $5 " Used)"}')
    cpu_model=$(grep "model name" /proc/cpuinfo | head -1 | cut -d: -f2 | sed 's/^ *//')
    architecture=$(uname -m)
    ip_address=$(hostname -I | awk '{print $1}')
    home_directory=$HOME
    current_shell=$SHELL

    printf "%-18s : %s\n" "Username" "$username"
    printf "%-18s : %s\n" "Hostname" "$hostname"
    printf "%-18s : %s\n" "Date & Time" "$current_date"
    printf "%-18s : %s\n" "Operating System" "$os_name"
    printf "%-18s : %s\n" "Kernel Version" "$kernel_version"
    printf "%-18s : %s\n" "System Uptime" "$uptime_info"
    printf "%-18s : %s\n" "CPU Model" "$cpu_model"
    printf "%-18s : %s\n" "Architecture" "$architecture"
    printf "%-18s : %s\n" "IP Address" "$ip_address"
    printf "%-18s : %s\n" "Home Directory" "$home_directory"
    printf "%-18s : %s\n" "Current Shell" "$current_shell"

    echo
    echo "----------------------- MEMORY -----------------------"
    echo

    printf "%-18s : %s\n" "Total RAM" "$total_ram"
    printf "%-18s : %s\n" "Used RAM" "$used_ram"
    printf "%-18s : %s\n" "Free RAM" "$free_ram"

    echo
    echo "---------------------- STORAGE -----------------------"
    echo

    printf "%-18s : %s\n" "Disk Usage" "$disk_usage"

    echo
    echo "============================================================"
}

display_report() {

    display_header
    echo "Loading system information..."
    sleep 1
    clear
    display_header

    generate_report

    echo
    read -p "Press Enter to return to Main Menu..."
}

save_report() {

    mkdir -p reports

    report_file="reports/system_report_$(date +%Y-%m-%d_%H-%M-%S).txt"

    {
    echo "============================================================"
    echo "               SYSTEM INFORMATION REPORT"
    echo "============================================================"
    echo

    generate_report

    } > "$report_file"

    echo
    echo
    echo "============================================================"
    echo "        Report saved successfully!"
    echo "        File Name : $report_file"
    echo "============================================================"
    echo
    read -p "Press Enter to return to Main Menu..."
}

about_project() {

    clear

    echo "============================================================"
    echo "                LINUX AUTOMATION SCRIPTS"
    echo "============================================================"
    echo
    echo " Course      : Operating System Lab"
    echo " Language    : Bash Shell Scripting"
    echo " Version     : 1.0"
    echo
    echo " Project Modules:"
    echo
    echo " 1. File Backup System"
    echo "    - Creates backup of files/folders"
    echo "    - Saves backup with date and time"
    echo
    echo " 2. File Manager"
    echo "    - Create, delete, rename, copy"
    echo "    - Move files using menu options"
    echo
    echo " 3. System Information Reporter"
    echo "    - Displays system information"
    echo "    - Saves report to a text file"
    echo
    echo " Team Members:"
    echo "  - Ritika KC"
    echo "  - Supriya Karki"
    echo "  - Ugin Dangol"
    echo
    echo " GitHub Repository:"
    echo " Linux_Automation_Scripts"
    echo
    echo "============================================================"
    echo
    read -p "Press Enter to return to Main Menu..."
}

while true
do
    display_header

    echo "                    MAIN MENU"
    echo
    echo "  [1] Display System Information"
    echo "  [2] Save Report to Text File"
    echo "  [3] About Project"
    echo "  [4] Exit"
    echo
    echo "============================================================"
    read -p "Enter your choice (1-4): " choice

    case $choice in

        1)
            display_report
            ;;

        2)
            save_report
            ;;

        3)
            about_project
            ;;

        4)
            clear
            echo
            echo "============================================================"
            echo "     Thank you for using System Information Reporter"
            echo "                     Goodbye!"
            echo "============================================================"
            echo
            exit 0
            ;;

        *)
            echo
            echo "============================================================"
            echo " Invalid choice!"
            echo " Please enter 1, 2, 3 or 4 only."
            echo "============================================================"
            sleep 2

    esac

done