#!/bin/bash

verifica_ip() {
    local host="$1"
    local ip="$2"
    local dns="$3"

    local adresa

    adresa=$(nslookup "$host" "$dns" | awk '/^Name:/{gasit=1; next} gasit && /^Address:/{print $2; exit}')

    if [[ "$adresa" == "$ip" ]]; then
        return 0
    else
        return 1
    fi
}

dns="8.8.8.8"

cat /etc/hosts | while read -r ip domeniu
do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    if ! verifica_ip "$domeniu" "$ip" "$dns"; then
        echo "Bogus IP for $domeniu in /etc/hosts!"
    fi
done

echo "Alex"
