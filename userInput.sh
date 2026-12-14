#!/bin/bash

touch todo.txt
#asks user for priority and verifies it is correct input
ask_priority(){
    priority=""
    while true; do
        read -p "Priority (High, Medium, Low): " p
        # lowercase the answer with tr (${p,,} needs bash 4; the server has bash 3.2)
        case "$(echo "$p" | tr '[:upper:]' '[:lower:]')" in
        "high") priority="High"; break;;
        "medium") priority="Medium"; break;;
        "low") priority="Low"; break;;
        *) echo "Invalid priority. Choose High, Medium, or Low.";;
        esac
    done
}
#asks user for title and limit checks it
ask_title() {
    while true; do
        read -p "Title (max 50 characters): " title
        if [ -z "$title" ]; then
            echo "Task title cannot be blank."
        elif [ ${#title} -gt 50 ]; then
            echo "Title is too long. Maximum is 50 characters."
        else
            return
        fi
    done
}
#Ask for a task ID until it is a number from 1 to the number of tasks
ask_id() {
    count=$(wc -l < todo.txt)
    while true; do
        read -p "Enter task ID: " id
        
        if [ "$id" -ge 1 -a "$id" -le "$count" ] 2>/dev/null; then
            return
        fi
        echo "Task ID not found."
    done
}
create_task(){
    id=$(($(wc -l < todo.txt) + 1))
    ask_title
    read -p "Description (Optional): " description
    ask_priority
    echo "$id|$title|$description|$priority|To-do" >> todo.txt
    echo "Task Created: $title with description '$description' and priority $priority"
}

#create_task