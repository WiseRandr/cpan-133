#!/bin/bash
# Edit a task / mark a task Completed.

edit_task() {
    if [ ! -s todo.txt ]; then
        echo "No tasks available."
        return
    fi
    ask_id

    # get the current values of the task
    line=$(sed -n "${id}p" todo.txt)
    title=$(echo "$line" | cut -d'|' -f2)
    description=$(echo "$line" | cut -d'|' -f3)
    priority=$(echo "$line" | cut -d'|' -f4)
    status=$(echo "$line" | cut -d'|' -f5)

    echo "1. Title"
    echo "2. Description"
    echo "3. Priority"
    read -p "What do you want to edit (1-3): " choice

    case "$choice" in
        1) ask_title ;;
        2) read -p "New description (leave empty to clear): " description ;;
        3) ask_priority ;;
        *) echo "Invalid choice. Choose 1, 2, or 3."; return ;;
    esac

    # replace that line in the file
    sed -i "${id}c\\$id|$title|$description|$priority|$status" todo.txt
    echo "Task $id updated successfully."
}

# Takes a task ID and changes its status to Completed
complete_task() {
    if [ ! -s todo.txt ]; then
        echo "No tasks available."
        return
    fi
    ask_id

    # get the current values of the task
    line=$(sed -n "${id}p" todo.txt)
    title=$(echo "$line" | cut -d'|' -f2)
    description=$(echo "$line" | cut -d'|' -f3)
    priority=$(echo "$line" | cut -d'|' -f4)

    status="Completed"

    # replace that line in the file
    sed -i "${id}c\\$id|$title|$description|$priority|$status" todo.txt
    echo "Task $id marked as $status."

    render_list "No." "Title" "Description" "Priority" "Status"
    render_header_split
    render_list "$id" "$title" "$description" "$priority" "$status"
}
