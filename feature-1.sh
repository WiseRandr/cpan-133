# Feature 1: Interactive Menu By Wise

clear

source common.sh

render_list "No." "Title" "Description" "Priority" "Status"
render_header_split

while IFS='|' read -r number title description priority status; do
  render_list "$number" "$title" "$description" "$priority" "$status"
done < todo.txt