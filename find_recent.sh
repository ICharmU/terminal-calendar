max_year=-1
max_month=-1
max_day=-1

for fname in *; do
	if [[ ${fname:0:2} == "20" && "$max_year" < "$fname" ]]; then
		max_year="$fname"
	fi
done

for month in "$max_year"/*; do
	if [[ "$max_month" < "$month" ]]; then
		max_month="$month"
	fi
done

for day in "$max_month"/*; do
	if [[ "$max_day" < "$day" ]]; then
		max_day="$day"
	fi
done

fagenda="$max_day/agenda.csv"
echo "$fagenda"
