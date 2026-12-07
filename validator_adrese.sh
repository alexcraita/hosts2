#!/bin/bash

cat /etc/hosts | while read -r  ip domeniu
do
    adresa=$(nslookup "$domeniu" 8.8.8.8 | awk '/^Name:/{gasit=1; next} gasit && /^Address:/{print $2; exit}')
    if [[ -n "$adresa" && "$ip" != "$adresa" ]]; then
        echo "Bogus IP for $domeniu in /etc/hosts!"
    fi
done
