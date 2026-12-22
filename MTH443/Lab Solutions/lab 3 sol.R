# 1. Load Required Libraries
# Ensure these are installed: install.packages(c("factoextra", "ggplot2", "dplyr"))
library(factoextra)
library(ggplot2)
library(dplyr)

# ==========================================
# DATASET #1: European Protein Consumption
# ==========================================

# Load data (Assuming first column is Country Name)
protein_data <- read.csv("eur_protein_consump.csv")

# Prepare data: Keep Country as ID, use numeric columns for PCA
protein_numeric <- protein_data %>% select(where(is.numeric))
rownames(protein_numeric) <- protein_data[,1] # Set country names as row IDs

# (a) Principal Component Projection
# We use scale = TRUE inside prcomp to handle standardization automatically
pca_protein <- prcomp(protein_numeric, scale = TRUE)

# Plot with Case Tags (Countries)
fviz_pca_ind(pca_protein, 
             title = "PCA Projection: European Protein Consumption",
             repel = TRUE) # repel prevents text overlapping

# (b) Proportion of Variation & Cumulative Plot
fviz_eig(pca_protein, addlabels = TRUE, choice = "variance")
# Cumulative variation plot
get_eig(pca_protein) # View numeric table of cumulative variance

# (c) Scree Plot & Elbow Observation
fviz_screeplot(pca_protein, addlabels = TRUE, ylim = c(0, 50))

# (d) Multidimensional Outliers
# Points furthest from the center (0,0) with high 'contrib' or 'cos2'
fviz_pca_ind(pca_protein, col.ind = "contrib", 
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"))

# (e) Identify Clusters & Characteristics
# Biplot shows how features (meat, eggs, etc.) influence the country clusters
fviz_pca_biplot(pca_protein, repel = TRUE,
                col.var = "blue", # Features
                col.ind = "#696969") # Countries


# ==========================================
# DATASET #2: Bank Financial Ratios
# ==========================================

# 1. Load data
bank_data <- read.csv("PS_bank_fin_ratio.csv", stringsAsFactors = FALSE)

# 2. Identify the ID column (usually the first one: Bank Name or Year)
bank_ids <- bank_data[, 1] 
raw_values <- bank_data[, -1] # Remove the ID column for cleaning

# 3. Clean and Force Numeric Conversion
# This step removes commas/symbols and converts everything to numbers
bank_numeric <- as.data.frame(lapply(raw_values, function(x) {
  # Remove commas, spaces, or other non-numeric characters
  clean_x <- gsub("[^0-9.-]", "", as.character(x))
  as.numeric(clean_x)
}))

# 4. Handle Missing Values (PCA cannot run with NAs)
# We replace NAs with the column mean (imputation)
bank_numeric <- as.data.frame(lapply(bank_numeric, function(x) {
  x[is.na(x)] <- mean(x, na.rm = TRUE)
  return(x)
}))

# Set the row names back for the projection labels
rownames(bank_numeric) <- bank_ids

# --- (a) Principal Component Projection ---
# scale = TRUE is mandatory because ratios like "Business per employee" 
# have much larger scales than "ROA"[cite: 5, 7].
pca_bank <- prcomp(bank_numeric, scale = TRUE)

# Plot with Case Tags (Identifiers) 
library(factoextra)
fviz_pca_ind(pca_bank, 
             title = "PCA Projection: Indian Public Sector Banks",
             repel = TRUE,        # Prevents label overlap
             geom = c("point", "text"))

# --- (b) & (c) Proportion of Variation & Scree Plot ---
# Look for the "elbow" to suggest the number of components [cite: 9, 10]
fviz_eig(pca_bank, addlabels = TRUE, ylim = c(0, 50))

# --- (d) Identify Multidimensional Outliers ---
# Banks with high 'cos2' are well-represented but far from the average [cite: 11]
fviz_pca_ind(pca_bank, col.ind = "cos2", 
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"))

# --- (e) Identify Clusters & Characteristics ---
# The biplot shows which ratios (ROE, NET NPA, etc.) drive the clusters [cite: 12]
fviz_pca_biplot(pca_bank, repel = TRUE,
                col.var = "blue",   # Financial Ratios
                col.ind = "gray")   # Banks