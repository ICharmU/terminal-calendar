curr_date=$(./current_date.sh)
fagenda="$curr_date/agenda.csv"
header="True"
cat "$fagenda" | while read line
do
	if [[ "$header" == "True" ]]; then
		header="False"
		continue
	fi
	status=$(echo "$line" | cut -d  "," -f 5)
	if [[ "$status" == "False" ]] then
		task_display=$(awk '{split($0,arr,","); if (arr[5]=="False") printf "\n%s [%s]\n---\nStatus: Incomplete\nDue: %s\nDescription: %s\n", arr[2], arr[1], arr[4], arr[3]}' <<< "$line")
	else
		task_display=$(awk '{split($0,arr,","); if (arr[5]=="True") printf "\n%s [%s]\n---\nStatus: Complete\nDue: %s\nDescription: %s\n", arr[2], arr[1], arr[4], arr[3]}' <<< "$line")
	fi
	echo -e "$task_display"
done 
