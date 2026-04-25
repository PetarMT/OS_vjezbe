#!/bin/bash

if [ "$#" -gt 1 ]; then

	echo "Zaprimljen je više od jednog argumenta"

else

	dir=$1

	if [ -d ./"$dir" ]; then

		zip -r svi_zapisi.zip "$dir"/

	else

		echo "Direktorij ne postoji"

	fi

fi
