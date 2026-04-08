#!/bin/bash
name="$(echo "$@" | sed 's/ /+/g')"

URL="https://api.hh.ru/vacancies?text=$name&search_field=name&per_page=20"

curl -s "$URL" | jq '.items[]' > ./hh.json