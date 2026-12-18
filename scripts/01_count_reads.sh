#!/usr/bin/env bash
set -euo pipefail

fastq_file="${1:-}"

if [[ -z "$fastq_file" ]]; then
  echo "Usage: $0 fichier.fastq" >&2
  exit 1
fi

if [[ ! -f "$fastq_file" ]]; then
  echo "Fichier introuvable : $fastq_file" >&2
  exit 1
fi

line_count=$(wc -l < "$fastq_file")
read_count=$((line_count / 4))

if (( line_count % 4 != 0 )); then
  echo "Avertissement : le nombre de lignes n’est pas multiple de 4." >&2
fi

echo "Fichier : $fastq_file"
echo "Reads estimés : $read_count"
