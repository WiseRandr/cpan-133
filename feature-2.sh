# Feature 2: View Tasks by priority

tput clear

source common.sh

while true; do
  echo
  read -r -p "Enter priority (High/Medium/Low), or q to return: " filter
  
  case "$filter" in
    High|Medium|Low) ./feature-1.sh "$filter";;
    0|q|Q) break;;
    *) echo "Invalid priority.";;
  esac
done
