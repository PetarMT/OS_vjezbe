#!/bin/bash

if [ "$#" -ne 1 ]; then

	echo "Nije unesen valjani broj argumenata"

else

	dir=$1

	if [ -d "$dir" ] && [ -e "$dir"/.git ]; then

		touch "$dir"/repozijtorij_info.txt

		wd=&(pwd)

		cd "$dir"

		git add repozijtorij_info.txt

		git commit -m "Proizvoljna poruka!"

		git log

		cd "$wd"

	else

		echo "Provjere nisu zadovoljene (Direktorij/.git)"

	fi

fi

