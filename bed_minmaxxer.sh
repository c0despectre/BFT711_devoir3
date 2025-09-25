#!/bin/bash

# Description: Reads .bed files, finding all regions with score >= a given threshold
#              and outputs the regions and their chromosomes in two separate files.

# Usage: bash bed_reader.sh <file.bed> <min_score>

# Inputs
file=$1
min_score=$2

# Selecting the regions with score >= threshold
awk -v thr="$min_score" '$5 > thr' "$file" >> "scores_above_${min_score}_${file}"

# Selecting the chromosomes of those regions
cut -f1 "scores_above_${min_score}_${file}" | sort | uniq >> "scores_above_${min_score}_chr_${file}"

