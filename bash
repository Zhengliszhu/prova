#!/bin/bash
DATASET_FILE = 
codi_pais="XX"
codi_e="XX"
echo "Opcio: "
read op
while [$op != "q"]; do
    case "$op" in
        q)
            echo "Sortint..."
        ;;
        sc)
            echo "Introdueix un pais:"
            read pais
            if [ -z "$pais" ]; then
                echo "El pais segueix sent $codi_pais"
            else
                codi = $(grep -i "$pais" "$DATASET_FILE" | cut -d',' -f8 | uniq)

                if [ -z "$codi" ]; then
                    echo "pais no trobat el pais és XX"
                    codi = "XX"
                elif [[ "$codi" == *" "* ]]; then
                    codi = "\"$codi\""
                else
                    codi_pais="$codi"
                fi
            fi
        ;;
        le)
            prov = $(grep "$codi_pais" "$DATASET_FILE" | cut -d',' -f4,5 | uniq | column -t)
            echo "$prov"
        ;;
        se)
            echo "Introdueix un estat: "
            read estat
            codi_e=$(grep "$codi_pais" "$DATASET_FILE" | grep -i "$estat" | cut -d',' -f4,5 | uniq )
            if [-z "$estat" "$DATASET_FILE"  ]; then
                echo "L'estat no pot estar buit"
            elif [[$estat == *" "*]]; then
                estat="\"$estat\""
            elif [ -z "$codi_e" ]; then
                $codi_e="XX"
                echo "estat assignat a XX"
            else
                codi_e="$estat"
        ;;
        lcp)
            paisos = $(grep "$codi_pais" "$DATASET_FILE" | cut -d',' -f2,11 | uniq | column -t)
            if [[$codi_pais == "XX"]]; then
                echo "selecciona un pais primer"
            else
                echo "$paisos"
            fi
        ;;
        ecp)
            if [[$codi_pais == "XX"]]; then
                echo "selecciona un pais primer"
            else
                arxiu = "{$codi_pais}.csv"
                grep "$codi_pais" "$DATASET_FILE" | cut -d',' -f2,11 | uniq | column -t > $arxiu
                echo "arxiu creat: $arxiu"
        ;;
        lce)
            if [$codi_pais = "XX"] || [$codi_e = "XX"]; then
                echo "selecciona un pais i un estat primer"
            else
                grep "$codi_pais" "$DATASET_FILE" | cut -d',' -f3,11 | uniq | column -t
