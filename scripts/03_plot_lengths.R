#!/usr/bin/env Rscript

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
  annotate(
    "text",
    x = mean_length,
    y = Inf,
    label = paste("Moyenne :", mean_length, "pb"),
    vjust = 1.5,
    color = "firebrick"
  ) +
  theme_classic() +
  labs(
    title = "Distribution des longueurs de reads",
    subtitle = paste(read_count, "reads analysés"),
    x = "Longueur (pb)",
    y = "Fréquence",
    caption = "FastQ-Explorer"
  )

ggsave(output_file, plot, width = 8, height = 6, dpi = 100)
message("Graphique créé : ", output_file)
