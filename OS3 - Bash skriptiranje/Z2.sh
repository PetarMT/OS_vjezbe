#!/bin/bash

broj_max=$1

if [[ "$broj_max" -lt 1 || "$broj_max" -gt 10 ]]; then
echo "Broj nije u rasponu od 1-10"

else


niz=()
broj_max="$broj_max"+1


for (( i=1; i<"$broj_max"; i++ )); do

niz+=("$i")

done

touch brojevi.txt

echo "${niz[@]}" > brojevi.txt


fi
