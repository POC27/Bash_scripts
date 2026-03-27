# UNIX Command Line Tools

### Exercise 00
script do:

- gets the name of a vacancy, "data scientist", as an argument (some later exercises will be based on this);
- downloads information about the first 20 vacancies that correspond to the search parameters;
- stores it in a file named `hh.json`.

### Exercise 01
Write a shell script called `json_to_csv.sh` that:
- executes jq with a filter written in a separate file `filter.jq`;
- filters the following 5 columns corresponding to the vacancies: "id," "created_at," "name," "has_test," and "alternate_url";
- save the result to the CSV file `hh.csv`.

### Exercise 02
shell script called `sorter.sh` that:
- sorts the `hh.csv` file from the previous exercise according to the "created_at" column, and then by "id" in ascending order;
- saves the result in the CSV file `hh_sorted.csv`.

### Exercise 03
Write a shell script called `cleaner.sh` that:
* takes "Junior," "Middle," or "Senior" from the position name. If the name does not contain any of these words, use "-" (e.g., "Senior Data Scientist" -> "Senior," "Analyst/Data Scientist" -> "-" and "Specialist/Data Scientist (Big Data, Predictive Analytics, Data Mining)" -> "-"). If there are multiple words, keep them all (e.g., "Middle/Senior Data Scientist" -> "Middle/Senior");
* saves the result in the CSV file `hh_positions.csv`.

the example of result below:

    "id","created_at","name","has_test","alternate_url"
    "35218725","2020-04-11T18:03:53+0300","Junior",false,"https://hh.ru/vacancy/35218725"
    "36359628","2020-04-11T19:25:48+0300","Senior",false,"https://hh.ru/vacancy/36359628"
    "35895583","2020-04-12T12:06:33+0300","-",false,"https://hh.ru/vacancy/35895583"

### Exercise 04
Write a shell script called `counter.sh` that:
* counts the unique values in the name column of the file you prepared in the previous exercise;
* sorts the table by that count in descending order;
* stores the result in the CSV file `hh_uniq_positions.csv`.

the example of result below:

    "name","count"
    "Junior",10
    "Middle",5
    "Senior",3

### Exercise 05
Write a shell script called `partitioner.sh` that:
- takes as input the result of Exercise 03;
- stores slices of data with different "created_at" dates in separate CSV files named for that date.

the example of such a file below:

    "id","created_at","name","has_test","alternate_url"
    "35218725","2020-04-11T18:03:53+0300","Junior",false,"https://hh.ru/vacancy/35218725"
    "36359628","2020-04-11T19:25:48+0300","Senior",false,"https://hh.ru/vacancy/36359628"

Write a shell script called `concatenator.sh` that:
- takes the separate files as input from the result of `partitioner.sh`;
- concatenates all the separate files into one CSV file.

The CSV file must have headers in the first row, as in the example. The CSV file resulting from `concatenator.sh` must be equal to the result of Exercise 3.
