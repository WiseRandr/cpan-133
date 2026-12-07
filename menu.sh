#!/bin/bash

# Feature 1: Interactive Menu By Wise
chmod a+rx feature-1.sh feature-2.sh

tput smcup
trap 'tput rmcup' EXIT

source common.sh

# Display the interactive menu
function display_menu() {
  clear
  STARTING_LINE=10
  
  move_down 0; echo "======================================================================="
  move_down 1; echo "||             Welcome to the Task Manager!                          ||"
  move_down 1; echo "||                                                                   ||"
  move_down 1; echo "||   * This application allows you to manage tasks                   ||"
  move_down 1; echo "||   * To select an option, enter the corresponding number           ||"
  move_down 1; echo "||       For example, enter 1 to add a new task                      ||"
  move_down 1; echo "||   * Use 'h' to go back to home and have the list of options       ||"
  move_down 1; echo "||   * Use 0 or 'q' to quit the application                          ||"
  move_down 1; echo "======================================================================="
  move_down 2 3; echo "0. Exit"
  move_down 1 3; echo "1. Add a new task"
  move_down 1 3; echo "2. View all tasks"
  move_down 1 3; echo "3. View tasks by priority"
  move_down 1 3; echo "4. Edit a task"
  move_down 1 3; echo "5. Delete a task"
  move_down 1 3; echo "6. Mark a task as completed or incomplete"
}

while(true)
do
  if [ "$FIRST_LOGIN" -eq 0 ]; then
    clear
    STARTING_LINE=10
    display_menu
    FIRST_LOGIN=1
  fi

  move_down 2 6; read -p "Enter option: " option

  case "$option" in
    1) choice=1 ;;
    2) ./feature-1.sh ;;
    3) ./feature-2.sh; FIRST_LOGIN=0 ;;
    4) choice=4 ;;
    5) choice=5 ;;
    6) choice=6 ;;
    h|H) FIRST_LOGIN=0 ;;
    0|q|Q) exit 0;;
    *) FIRST_LOGIN=0 ;; # Invalid option goes back to the menu
  esac
done

clear