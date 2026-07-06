curr_date=$(./current_date.sh)
fagenda="$curr_date/agenda.csv"
file_contents=$(cat "$curr_date" ? 2>nul)


header="True"
cat "$fagenda" | while read line
do
	if [[ "$header" == "True" ]]; then
		header="False"
		continue
	fi
	task_display=$(awk '{split($0,arr,","); if (arr[5]=="False") printf "%s [%s]\n---\nStatus: Incomplete\nDue: %s\nDescription: %s", arr[2], arr[1], arr[4], arr[3]}' <<< "$line")
	echo -e "$task_display"
	task_display=$(awk '{split($0,arr,","); if (arr[5]=="True") printf "%s [%s]\n---\nStatus: Complete\nDue: %s\nDescription: %s", arr[2], arr[1], arr[4], arr[3]}' <<< "$line")
	echo -e "$task_display"
done 
