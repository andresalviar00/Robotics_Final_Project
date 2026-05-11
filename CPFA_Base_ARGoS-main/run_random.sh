#!/bin/bash

rm -f modified_random_results.txt
rm -f temp_output.txt

for i in {1..50}
do
    echo "Run $i"

    argos3 -c experiments/Random_CPFA_r24_tag256_10by10.xml 2>&1 | tee temp_output.txt

    grep -E '^[0-9]+\.[0-9]+, [0-9]+\.[0-9]+, [0-9]+' temp_output.txt >> modified_random_results.txt

done

rm -f temp_output.txt
