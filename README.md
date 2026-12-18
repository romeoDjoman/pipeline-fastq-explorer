# FastQ-Explorer

J’ai développé FastQ-Explorer dans le cadre de la constitution de mon portfolio bioinformatique. Ce projet explore la structure d’un fichier FASTQ non compressé, extrait les longueurs des reads et produit une visualisation sous R.

L’objectif est de montrer une chaîne de traitement simple et lisible, depuis le fichier brut jusqu’à un tableau CSV et une figure. Il s’agit d’une première exploration de données, pas d’un pipeline complet de contrôle qualité NGS.

## Résultat visible

Le graphique ci-dessous est produit par le script R à partir de la table de longueurs extraite du fichier FASTQ d’exemple.

![Distribution des longueurs de reads générée par FastQ-Explorer](https://github.com/user-attachments/assets/d6b08703-edb4-402a-83a3-4175c8c7c351)

Les étapes de l’analyse sont les suivantes :

```mermaid
flowchart LR
  A[Fichier FASTQ] --> B[Comptage des reads<br/>Bash]
  A --> C[Longueur de chaque read<br/>awk]
  C --> D[Table CSV]
  D --> E[Histogramme<br/>R et ggplot2]
```

## Utilisation

Prérequis : Bash, `awk`, R et le package `ggplot2`.

```bash
git clone https://github.com/romeoDjoman/pipeline-fastq-explorer.git
cd pipeline-fastq-explorer
bash scripts/01_count_reads.sh data/sample.fastq
bash scripts/02_extract_lengths.sh data/sample.fastq
Rscript scripts/03_plot_lengths.R
```

## Scripts employés

<details open>
<summary><strong>1. Comptage des reads</strong></summary>

```bash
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
```

[Voir le fichier source](./scripts/01_count_reads.sh)

</details>

<details open>
<summary><strong>2. Extraction des longueurs</strong></summary>

```bash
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
```

[Voir le fichier source](./scripts/02_extract_lengths.sh)

</details>

<details open>
<summary><strong>3. Visualisation sous R</strong></summary>

```r
library(ggplot2)

input_file <- "outputs/read_lengths.csv"
output_file <- "outputs/length_dist.png"

if (!file.exists(input_file)) {
  stop("Fichier introuvable : ", input_file)
}

data <- read.csv(input_file, stringsAsFactors = FALSE)
data$Length <- as.numeric(data$Length)

if (anyNA(data$Length)) {
  stop("La colonne Length contient des valeurs non numériques.")
}

mean_length <- round(mean(data$Length), 1)
read_count <- nrow(data)

plot <- ggplot(data, aes(x = Length)) +
  geom_histogram(binwidth = 5, fill = "steelblue", color = "white") +
  geom_vline(xintercept = mean_length, color = "firebrick", linetype = "dashed") +
  theme_classic() +
  labs(
    title = "Distribution des longueurs de reads",
    subtitle = paste(read_count, "reads analysés"),
    x = "Longueur (pb)",
    y = "Fréquence",
    caption = "FastQ-Explorer"
  )

ggsave(output_file, plot, width = 8, height = 6, dpi = 100)
```

[Voir le fichier source](./scripts/03_plot_lengths.R)

</details>

## Ce que ce projet illustre

- traitement de fichiers FASTQ en ligne de commande ;
- scripts Bash avec validation des arguments et des fichiers ;
- extraction de données textuelles avec `awk` ;
- préparation d’un tableau CSV et visualisation avec R/`ggplot2` ;
- séparation des étapes d’un traitement pour faciliter leur lecture et leur réutilisation.

## Périmètre et limites

FastQ-Explorer fournit une première exploration de la structure et des longueurs de reads. Il ne calcule pas les scores de qualité par base, ne détecte pas les adaptateurs, ne réalise pas de trimming et n’interprète pas la qualité biologique des reads.

## Technologies

Bash · awk · R · ggplot2 · FASTQ

## Auteur

[Roméo DJOMAN](https://github.com/romeoDjoman) · [LinkedIn](https://www.linkedin.com/in/romeodjoman)
