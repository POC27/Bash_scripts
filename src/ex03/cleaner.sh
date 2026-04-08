#!/bin/bash

awk -F'"' -v col=6 '
NR == 1 {
    print
    next
}
BEGIN {OFS=FS}
{
    if ($col ~ "Junior") {
        $col = "Junior"
    }
    else if ($col ~ "Middle") {
        $col = "Middle"
    }
    else if ($col ~ "Senior") {
        $col = "Senior"
    }
    else {
        $col = "-"
    }
    print
}
' ../ex02/hh_sorted.csv > ./hh_positions.csv