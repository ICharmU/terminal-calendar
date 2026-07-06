
#!/bin/bash
curr_dir=$(./current_date.sh)
$(mkdir "$curr_dir" -p)
fagenda="$curr_dir/agenda.csv"
if ! [ -f "$fagenda" ]; then
	$(touch "$fagenda")
	echo "task_id,task_name,task_description,task_due,task_complete" >> "$fagenda"
	echo "New day started under: $fagenda"
fi
