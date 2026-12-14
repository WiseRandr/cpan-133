# Feature 1: Interactive Menu By Wise

tput clear

source common.sh

filter="${1:-}"

render_list "No." "Title" "Description" "Priority" "Status"
render_header_split

while IFS='|' read -r number title description priority status; do
  if [[ -z "$filter" || "$priority" == "$filter" ]]; then
    render_list "$number" "$title" "$description" "$priority" "$status"
  fi
done < todo.txt