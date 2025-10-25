#!/bin/bash

dates=$(tail -n +2 "../ex03/hh_positions.csv" | cut -d',' -f2 | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}')
head=$(head -1 "../ex03/hh_positions.csv")

for date in $(echo "$dates"); do
    name="${date}.csv"
    echo "$head" > "$name"
    grep "${date}" "../ex03/hh_positions.csv" >> "$name"
done