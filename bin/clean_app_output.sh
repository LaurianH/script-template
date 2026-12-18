#!/bin/bash

# Replaces 'fail' (any case) with 'FAILURE' in a copy of the file.

file="$1"
outfile="cleaned_$(basename "$file")"

if [ ! -f "$file" ]; then
    echo "File not found: $file"
    exit 1
fi

sed -E 's/[Ff][Aa][Ii][Ll]ed/FAILURE/Ig; s/[Ff][Aa][Ii][Ll]/FAILURE/Ig' "$file" | tee "$outfile"