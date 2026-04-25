#!/bin/bash

broj=1
r_dir="screenshots"


for d_zapis in "$r_dir"/*; do


if [ -f "$d_zapis" ]; then

st_ime=$(basename "$d_zapis")
nv_ime="${r_dir}/screenshots_${broj}_${st_ime}"

mv "$d_zapis" "$nv_ime"


broj=$((broj + 1))


echo "$nv_ime"


fi

done







