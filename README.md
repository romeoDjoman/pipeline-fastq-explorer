# FastQ-Explorer

Projet personnel conçu et développé par **Roméo DJOMAN** pour explorer la structure de fichiers FASTQ non compressés. Il extrait des informations directement depuis le fichier, prépare une table de longueurs de reads et génère une visualisation sous R.

Ce dépôt fait partie de mon portfolio bioinformatique. Il montre comment combiner Bash, `awk` et R pour produire un résultat reproductible à partir d’un fichier de séquençage, sans charger l’ensemble des données en mémoire dans R.

## Résultats produits

À partir d’un fichier FASTQ, les scripts :

- comptent les reads à partir de la structure en quatre lignes du format FASTQ ;
- extraient les identifiants et les longueurs des séquences dans `outputs/read_lengths.csv` ;
- produisent un histogramme de distribution des longueurs dans `outputs/length_dist.png`.

![Exemple de distribution des longueurs](https://github.com/user-attachments/assets/d6b08703-edb4-402a-83a3-4175c8c7c351)

## Utilisation

Prérequis : Bash, `awk`, R et le package `ggplot2`.

```bash
git clone https://github.com/romeoDjoman/pipeline-fastq-explorer.git
cd pipeline-fastq-explorer
bash scripts/01_count_reads.sh data/sample.fastq
bash scripts/02_extract_lengths.sh data/sample.fastq
Rscript scripts/03_plot_lengths.R
```

## Scripts à consulter

- [`01_count_reads.sh`](./scripts/01_count_reads.sh) : vérification du fichier et comptage des reads ;
- [`02_extract_lengths.sh`](./scripts/02_extract_lengths.sh) : création de la table de longueurs avec `awk` ;
- [`03_plot_lengths.R`](./scripts/03_plot_lengths.R) : histogramme et calcul de la longueur moyenne ;
- [`outputs/`](./outputs) : résultats générés localement.

## Compétences illustrées

- traitement de fichiers FASTQ en ligne de commande ;
- scripts Bash avec validation des arguments et des fichiers ;
- extraction de données textuelles avec `awk` ;
- préparation d’un tableau CSV et visualisation avec R/`ggplot2` ;
- séparation des étapes d’un traitement pour faciliter leur lecture et leur réutilisation.

## Périmètre et limites

FastQ-Explorer fournit une première exploration de la structure et des longueurs de reads. Il ne remplace pas un contrôle qualité complet : il ne calcule pas les scores de qualité par base, ne détecte pas les adaptateurs, ne réalise pas de trimming et n’interprète pas la qualité biologique des reads.

## Technologies

Bash · awk · R · ggplot2 · FASTQ

## Auteur

[Roméo DJOMAN](https://github.com/romeoDjoman) · [LinkedIn](https://www.linkedin.com/in/romeodjoman)
