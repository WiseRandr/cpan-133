#!/bin/bash

# Feature 1: Interactive Menu By Wise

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
    FIRST_LOGIN=1
    display_menu
  fi

  move_down 2 6; read -p "Enter your choice: " choice

  if [ "$choice" -eq 1 ]; then
    move_down 1; echo "You selected: Add a new task"
  elif [ "$choice" -eq 2 ]; then
    ./feature-2.sh
  elif [ "$choice" == "h" ] || [ "$choice" == "H" ]; then
   display_menu
  elif [ "$choice" -eq 0  ] || [ "$choice" == "q" ] || [ "$choice" == "Q" ]; then
    move_down 2; echo "Exiting the application. Goodbye!"
    move_down 3; echo
    exit 0
  else
    move_down 1; echo "Invalid choice. Please try again."
  fi
done