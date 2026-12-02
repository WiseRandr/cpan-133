STARTING_LINE=10
LEFT_MARGIN=0
MARGIN=0
FIRST_LOGIN=0

# Dynamically move the cursor down by a specified number of lines
function move_down() {
  (( STARTING_LINE += $1 ))
  local MARGIN=$(( LEFT_MARGIN + ${2:-0} ))
  tput cup "$STARTING_LINE" "$MARGIN"
}
