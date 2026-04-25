#!/bin/bash

# :D 		Skripta mora proći kroz sve datoteke u direktoriju i ispisati samo one datoteke koje imaju zadani nastavak.
# :D 		Ako ne postoji nijedna datoteka s tim nastavkom, skripta mora ispisati poruku da nema takvih datoteka.
# :D 		U ispisu moraju biti uključene samo datoteke i to njihovi nazivi bez korijenskih direktorija (apsolutnih putanja)
# :D 		Ako korisnik ne proslijedi točno 2 argumenta, prekinite rad skripte i ispišite poruku da je potrebno proslijediti točno 2 argumenta.



aps_put=$1
# prvi argument je apsolutna putanja do direktorija

ext=$2
# drugi argument je datotečni nastavak

if [ -z "$aps_put" ] || [ -z "$ext" ]; then
echo "POTREBNO JE PROSLJEDITI TOČNO 2 ARGUMENTA!"

else

for datoteka in "$aps_put"/*$ext; do

if [ -f "$datoteka" ]; then
basename $datoteka
else
echo "nema takvih datoteka"
fi

done



fi


