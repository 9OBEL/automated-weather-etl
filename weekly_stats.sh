#!/bin/bash

# 1. Extract column 6 (accuracy) from the last 7 rows into scratch.txt, then load into an array
echo $(tail -7 synthetic_historical_fc_accuracy.tsv | cut -f6) > scratch.txt
week_fc=($(cat scratch.txt))

# Print raw values to verify
echo "Raw accuracies:"
for i in {0..6}; do
    echo "${week_fc[$i]}"
done

# 2. Convert negative values to positive (absolute error)
for i in {0..6}; do
    if [[ ${week_fc[$i]} -lt 0 ]]; then
        week_fc[$i]=$(( (-1) * week_fc[$i] ))
    fi
done

# 3. Find the minimum and maximum absolute error
minimum=${week_fc[0]}
maximum=${week_fc[0]}

for item in "${week_fc[@]}"; do
    if [[ $minimum -gt $item ]]; then
        minimum=$item
    fi
    if [[ $maximum -lt $item ]]; then
        maximum=$item
    fi
done

echo "minimum absolute error = $minimum"
echo "maximum absolute error = $maximum"
