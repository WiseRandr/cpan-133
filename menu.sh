#!/bin/bash

# Feature 1: Interactive Menu By Wise
chmod a+rx feature-1.sh feature-2.sh common.sh userInput.sh editTask.sh deleteTask.sh

tput smcup
trap 'tput rmcup' EXIT

source common.sh      # move_down, render_list, render_header_split
source userInput.sh   # creates todo.txt if missing; create_task, ask_* helpers
source editTask.sh    # edit_task, complete_task
source deleteTask.sh  # delete_task

# Display the interactive menu
function display_menu() {
  tput clear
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
    tput clear
    STARTING_LINE=10
    display_menu
    FIRST_LOGIN=1
  else
    ./feature-1.sh                                # after an action, always show the list
    STARTING_LINE=$(( $(wc -l < todo.txt) + 2 ))  # put the prompt right under the list
  fi

  move_down 2 6; read -p "Enter option: " option

  case "$option" in
    1) tput clear; create_task ;;
    2) ;;  # the list is shown at the top of the loop
    3) ./feature-2.sh; FIRST_LOGIN=0 ;;
    4) ./feature-1.sh; echo; edit_task ;;     # show the list first so the IDs are visible
    5) ./feature-1.sh; echo; delete_task ;;
    6) ./feature-1.sh; echo; complete_task ;;
    h|H) FIRST_LOGIN=0 ;;
    0|q|Q) exit 0;;
    *) FIRST_LOGIN=0 ;; # Invalid option goes back to the menu
  esac
done

tput clear