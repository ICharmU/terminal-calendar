#!/bin/bash
prev_agenda=$(./find_recent.sh)

curr_dir=$(./current_date.sh)
$(mkdir "$curr_dir" -p)
fagenda="$curr_dir/agenda.csv"
if ! [ -f "$fagenda" ]; then
	$(touch "$fagenda")
	echo "task_id,task_name,task_description,task_due,task_complete" >> "$fagenda"
	if [ -f "$prev_agenda" ]; then
		# If any agendas exist, pull the most recent one
		# Reindex ids to avoid duplication when marking tasks as complete
		i=1
		while read line; do
			status=$(echo "$line" |  cut -d "," -f 5)
			if [[ "$status" == "False" ]]; then
				line=$(echo "$line" | cut -d "," -f 1 --complement)
				line="$i,$line"
				echo "$line" >> "$fagenda"
				((i=i+1))
			fi
		done < "$prev_agenda"
		echo "Previous agenda reused from $prev_agenda"
	fi
	echo "New day started under: $fagenda"
fi

