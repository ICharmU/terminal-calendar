#!/bin/bash
read -p "Task Name: " task_name
read -p "Task Description: " task_desc
read -p "Task Due Date: " task_due
curr_date=$(./current_date.sh)
agenda_path="$curr_date/agenda.csv"
task_id=$(cat "$agenda_path" | wc -l)
task_complete=False
item="$task_id,$task_name,$task_desc,$task_due,$task_complete"
echo "$item" >> "$agenda_path"
echo "$task_id"
echo "$agenda_path"




