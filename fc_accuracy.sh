#!/bin/bash

# 1. Extract yesterday's forecast (col 5) and today's observed temp (col 4)
yesterday_fc=$(tail -2 rx_poc.log | head -1 | cut -d $'\t' -f5 | grep -Eo -e '-?[0-9]+')
today_temp=$(tail -1 rx_poc.log | cut -d $'\t' -f4 | grep -Eo -e '-?[0-9]+')

# 2. Calculate accuracy
accuracy=$(($yesterday_fc - $today_temp))
echo "accuracy is $accuracy"

# 3. Assign accuracy label
if [ -1 -le $accuracy ] && [ $accuracy -le 1 ]; then
    accuracy_range=excellent
elif [ -2 -le $accuracy ] && [ $accuracy -le 2 ]; then
    accuracy_range=good
elif [ -3 -le $accuracy ] && [ $accuracy -le 3 ]; then
    accuracy_range=fair
else
    accuracy_range=poor
fi
echo "Forecast accuracy is $accuracy_range"

# 4. Extract today's date from the last row and append to historical_fc_accuracy.tsv
row=$(tail -1 rx_poc.log)
year=$(echo "$row" | cut -d $'\t' -f1)
month=$(echo "$row" | cut -d $'\t' -f2)
day=$(echo "$row" | cut -d $'\t' -f3)

echo -e "$year\t$month\t$day\t$today_temp\t$yesterday_fc\t$accuracy\t$accuracy_range" >> historical_fc_accuracy.tsv
