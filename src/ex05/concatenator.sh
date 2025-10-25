#!/bin/bash

echo "$(head -1 "../ex03/hh_positions.csv")" > ./concatenator.csv

names=$(find . -name "*.csv" ! -name "concatenator.csv" | sed 's|^\./||g')

for name in $names; do
    tail -n +2 "$name" >> ./concatenator.csv
done