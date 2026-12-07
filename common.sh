STARTING_LINE=10
LEFT_MARGIN=0
FIRST_LOGIN=0

# Dynamically move the cursor down by a specified number of lines
function move_down() {
  (( STARTING_LINE += $1 ))
  local MARGIN=$(( LEFT_MARGIN + ${2:-0} ))
  tput cup "$STARTING_LINE" "$MARGIN"
}

function render_list() {
  printf "%-5s %-20s %-35s %-10s %s\n" "$1" "$2" "$3" "$4" "$5"
}

function render_header_split() {
  echo "=========================================================================================="
}
