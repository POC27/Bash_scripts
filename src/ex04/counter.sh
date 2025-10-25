#!/bin/bash

echo "\"name\",\"count\"" > ./hh_uniq_positions.csv
echo "\"Junior\",$(grep -c "Junior" ../ex03/hh_positions.csv)" >> ./hh_uniq_positions.csv
echo "\"Middle\",$(grep -c "Middle" ../ex03/hh_positions.csv)" >> ./hh_uniq_positions.csv
echo "\"Middle\",$(grep -c "Senior" ../ex03/hh_positions.csv)" >> ./hh_uniq_positions.csv