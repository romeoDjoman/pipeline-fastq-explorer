#!/usr/bin/env bash
set -euo pipefail

fastq_file="${1:-}"
output_file="outputs/read_lengths.csv"

if [[ -z "$fastq_file" ]]; then
  echo "Usage: $0 fichier.fastq" >&2
  exit 1
fi

if [[ ! -f "$fastq_file" ]]; then
  echo "Fichier introuvable : $fastq_file" >&2
  exit 1
fi

mkdir -p outputs
echo "SeqID,Length" > "$output_file"

awk '
  NR % 4 == 1 { id = substr($1, 2) }
  NR % 4 == 2 { print id "," length($0) }
' "$fastq_file" >> "$output_file"

echo "Table créée : $output_file"
