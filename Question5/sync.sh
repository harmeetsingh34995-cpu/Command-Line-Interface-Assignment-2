#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <dir_A> <dir_B>"
    exit 1
fi

dir_A="$1"
dir_B="$2"


if [ ! -d "$dir_A" ] || [ ! -d "$dir_B" ]; then
    echo "Both arguments must be directories"
    exit 1
fi

listA=$(mktemp)
listB=$(mktemp)


find "$dir_A" -maxdepth 1 -type f -printf "%f\n" | sort > "$listA"
find "$dir_B" -maxdepth 1 -type f -printf "%f\n" | sort > "$listB"

echo "Files only in $dirA:"
comm -23 "$listA" "$listB"
echo

echo "Files only in $dirB:"
comm -13 "$listA" "$listB"
echo

echo "Files present in both directories:"
comm -12 "$listA" "$listB" | while read -r file; do
    if cmp -s "$dir_A/$file" "$dir_B/$file"; then
        echo "$file : SAME"
    else
        echo "$file : DIFFERENT"
    fi
done

rm "$listA" "$listB"

