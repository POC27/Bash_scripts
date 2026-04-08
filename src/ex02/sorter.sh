#!/bin/bash

cat ../ex01/hh.csv | sort -t',' -k2,2 -k1,1 > ./hh_sorted.csv