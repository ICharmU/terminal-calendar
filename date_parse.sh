date_item=$(date -I)
year=${date_item:0:4}
month=${date_item:5:2}
day=${date_item:8:2}
curr_dir="$year/$month/$day"
$(mkdir "$curr_dir" -p)
$(cd "$curr_dir"; touch timed.txt untimed.txt recurring.txt)
echo $(ls)
echo "$date_item"
