#!/bin/bash

# [PT-BR]
# SCRIPT PARA GERAR OS TIPOS QUE VOCÊ QUER PARA
# FAZER CONJUNTOS

# [EN-US]
# SCRIPT TO GENERATE THE KIND OF THINGS YOU WANT
# TO MAKE THE SETS

DIR="./things"

echo "=-= ========================= THINGS GENERATOR ========================= =-="
echo " T h e  T h i n g s  F o l d e r s  W i l l  B e  C r e a t e d  O n : $DIR "
echo ""

source "check_venv.sh"

echo -n "Type the name of the thing you would like to make a set (space-separated): "
read -a things_list

if [ ${#things_list[@]} -eq 0 ]; then
    echo "ERROR: No word was typed"

    return 1 2>/dev/null || exit 1
fi

echo ""
echo "Creating folders..."

for thing in "${things_list[@]}"; do
    complete_dir="$DIR/$thing"

    if mkdir -p "$complete_dir"; then
        echo "Folder '$thing' successfully created."
    else
        echo "Couldn't create '$thing' folder."
    fi

done

echo ""
echo "End of the process."

echo "=-= ==================================================================== =-="