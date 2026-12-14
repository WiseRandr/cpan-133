#!/bin/bash
# Delete a task. Needs userInput.sh loaded first (uses ask_id)

delete_task() {
    if [ ! -s todo.txt ]; then
        echo "No tasks available."
        return
    fi

    ask_id

    # keep every line except the one that starts with that ID
    grep -v "^$id|" todo.txt > temp.txt
    mv temp.txt todo.txt

    # renumber the IDs so they stay 1, 2, 3...
    cut -d'|' -f2- todo.txt | nl -w1 -s'|' > temp.txt
    mv temp.txt todo.txt
    echo "Task deleted successfully."
}