complete_id="$1"
echo "complete_id=$complete_id"
curr_dir=$(./current_date.sh)
fagenda="$curr_dir/agenda.csv"

cp_loc="$curr_dir/cp_agenda.csv"
$(touch "$cp_loc")
hlines=1
while IFS="," read -r task_id _2 _3 _4 task_complete;
do
	if ((hlines))
	then
		((hlines--))
		echo "$task_id,$_2,$_3,$_4,$task_complete" >> "$cp_loc"
		continue
	fi
	if [[ "$task_id" == "$complete_id" ]]
	then
		echo "$task_id,$_2,$_3,$_4,True" >> "$cp_loc"
	else
		echo "$task_id,$_2,$_3,$_4,$task_complete" >> "$cp_loc"
	fi
done < "$fagenda"
$(rm -rf "$fagenda")
$(cp "$cp_loc" "$fagenda")
$(rm -rf "$cp_loc")
