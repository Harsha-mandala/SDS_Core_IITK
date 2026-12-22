






































# ==========================================
# MTH 443: Lab Problem Set 1 - Corrected Solution
# ==========================================

# 1. INSTALL PACKAGES (Run once if not installed)
# install.packages(c("ggplot2", "reshape2", "corrplot", "aplpack", "GGally"))

library(ggplot2)
library(reshape2)
library(corrplot)
library(aplpack)  # For Chernoff Faces
library(GGally)   # For Scatterplot Matrix

# ==========================================
# PROBLEM #1: World Economic Development Data
# ==========================================

# --- 1. Load Data ---
# The file has a title row, so we skip line 1 to get headers.
eco_data <- read.csv("eco_dev_data.csv", skip = 1, header = TRUE, row.names = 1)

# Check if data loaded correctly (should be numeric)
# summary(eco_data)

# --- (i) Box-Whisker Plots & IQR ---
# Calculate IQR for all variables
iqr_vals <- sapply(eco_data, IQR)
cat("\n--- (i) IQR Analysis ---\n")
print(iqr_vals)
cat("Max IQR Variable:", names(iqr_vals)[which.max(iqr_vals)], "\n")
cat("Min IQR Variable:", names(iqr_vals)[which.min(iqr_vals)], "\n")

# Plot Boxplots
eco_melt <- melt(as.matrix(eco_data))
colnames(eco_melt) <- c("Country", "Indicator", "Value")
p1 <- ggplot(eco_melt, aes(x = Indicator, y = Value)) +
  geom_boxplot(fill = "lightblue") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  ggtitle("Box-Whisker Plots")
print(p1)

# --- (ii) Scatterplot Matrix ---
# Note: This plot is large. Use specific columns if it's too slow.
p2 <- ggpairs(eco_data, title = "Scatterplot Matrix", 
              upper = list(continuous = wrap("cor", size = 2)))
print(p2)

# --- (iii) Mean Vector ---
mean_vector <- colMeans(eco_data)
cat("\n--- (iii) Mean Vector ---\n")
print(mean_vector)

# --- (iv) Profile Plot (All Cases) ---
# Profile plots work best on standardized data, but lab asks for observed features
par(mar = c(5, 4, 4, 2) + 0.1) # Reset margins
matplot(t(eco_data), type = "l", lty = 1, col = rainbow(nrow(eco_data)),
        xaxt = "n", main = "Profile Plot (All Countries)", ylab = "Value")
axis(1, at = 1:ncol(eco_data), labels = colnames(eco_data), las = 2)

# --- (v) Developed vs Under-developed ---
dev_countries <- subset(eco_data, gnpper > 1.5)
underdev_countries <- subset(eco_data, gnpper < -0.8)

cat("\n--- (v) Subgroup Means ---\n")
print(colMeans(dev_countries))
print(colMeans(underdev_countries))

# --- (vi) Covariance & Correlation ---
cov_mat <- cov(eco_data)
cor_mat <- cor(eco_data)

# --- (viii) Correlation Heatmap & Weak Correlations ---
corrplot(cor_mat, method = "color", type = "upper", 
         tl.col = "black", tl.cex = 0.7, main = "Correlation Heatmap")

# Find weak correlations (< 0.2 with ALL other variables)
# We set diagonal to 1 to ignore self-correlation
diag(cor_mat) <- 1 
weak_condition <- apply(abs(cor_mat), 1, function(x) {
  # Sort correlations, ignore the 1.0 (self), take the next highest
  max_other <- sort(x, decreasing = TRUE)[2]
  return(max_other < 0.2)
})

cat("\n--- (viii) Correlation Analysis ---\n")
if(any(weak_condition)) {
  cat("Weakly correlated variables:", names(which(weak_condition)), "\n")
} else {
  cat("No variables found with all correlations < 0.2\n")
}

# Find Max/Min Correlations
diag(cor_mat) <- NA # Ignore diagonal
max_c <- max(cor_mat, na.rm = TRUE)
min_c <- min(cor_mat, na.rm = TRUE)
max_idx <- which(cor_mat == max_c, arr.ind = TRUE)[1,]
min_idx <- which(cor_mat == min_c, arr.ind = TRUE)[1,]

cat("Max Correlation:", max_c, "between", rownames(cor_mat)[max_idx[1]], "and", colnames(cor_mat)[max_idx[2]], "\n")
cat("Min Correlation:", min_c, "between", rownames(cor_mat)[min_idx[1]], "and", colnames(cor_mat)[min_idx[2]], "\n")

# --- (ix) Chernoff Faces (Eco Data) ---
# FIX FOR MARGIN ERROR:
dev.new() # Opens a new plot window (optional, helps in RStudio)
par(mar = c(0, 0, 1, 0)) # Set very small margins
faces(eco_data[1:25,], main = "Chernoff Faces (Eco Data - First 25)")

# ==========================================
# PROBLEM #2: Wine Dataset (Corrected)
# ==========================================

library(aplpack)

# 1. Load Data
wine_data <- read.csv("Wine_data.csv")

# 2. CLEAN DATA: Remove columns that are entirely NA
# This fixes the "trailing commas" issue in the CSV file
wine_data <- wine_data[, colSums(is.na(wine_data)) < nrow(wine_data)]

# 3. Check for any remaining NAs (optional)
# If there are still NAs in valid columns, omit those rows
wine_data <- na.omit(wine_data)

# 4. Prepare Features (Remove 'Type' column)
wine_features <- wine_data[, -1] 

# 5. Plot Chernoff Faces
# We use a new device and small margins to avoid margin errors
dev.new() 
par(mar = c(0, 0, 1, 0)) 
faces(wine_features[1:25,], main = "Chernoff Faces (Wine - First 25)")

# ------------------------------------------
# (b) Cluster & Identify Types
# ------------------------------------------
# Plot faces labeled by their actual Type to see if they group visually
# Sort by Type first so A, B, and C are grouped together
wine_sorted <- wine_data[order(wine_data$Type),]

# Pick 5 samples from each Type to inspect
sample_indices <- c(
  head(which(wine_sorted$Type == "A"), 5),
  head(which(wine_sorted$Type == "B"), 5),
  head(which(wine_sorted$Type == "C"), 5)
)

dev.new()
par(mar = c(0, 0, 1, 0))
faces(wine_sorted[sample_indices, -1], 
      labels = wine_sorted$Type[sample_indices],
      main = "Wine Faces Grouped by Type (A, B, C)")

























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




















# Install and load required libraries
if(!require(FactoMineR)) install.packages("FactoMineR")
if(!require(factoextra)) install.packages("factoextra")
if(!require(MVN)) install.packages("MVN")

library(FactoMineR)
library(factoextra)
library(MVN)

# 1. Load data skipping the descriptive header on line 1
eco_dev <- read.csv("eco_dev_data.csv", skip = 1, row.names = 1)

# (i) Feature clustering using PCA
# We scale variables because they have different units (e.g., GNP vs percentages)
res_pca_eco <- PCA(eco_dev, scale.unit = TRUE, graph = FALSE)

# Visualize variable clustering (Correlation Circle)
fviz_pca_var(res_pca_eco, col.var = "contrib", 
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"), 
             repel = TRUE) +
  ggtitle("Feature Clustering (Variable Correlation Plot)")

# (ii) PCA based ranking of world economies
# Typically, PC1 represents the general development level. 
# Check loadings: variables like GNPPER should have positive loadings.
pc1_loadings <- res_pca_eco$var$coord[,1]
scores <- res_pca_eco$ind$coord[,1]

# If GNPPER correlates negatively with PC1, flip the scores
if(pc1_loadings["gnpper"] < 0) { scores <- -scores }

eco_ranking <- data.frame(Country = rownames(eco_dev), Development_Score = scores)
eco_ranking <- eco_ranking[order(-eco_ranking$Development_Score), ]
print("Top 10 Ranked Economies:")
print(head(eco_ranking, 10))

# (iii) Check multivariate normality (using the updated argument name)
# The argument is now 'mvn_test' instead of 'mvnTest'
mvn_eco <- mvn(data = eco_dev, mvn_test = "hz") 
print(mvn_eco$multivariateNormality)


# --- Dataset #2: Bank Financial Ratios ---

# Load bank data
bank_data <- read.csv("PS_bank_fin_ratio.csv", skip = 1, row.names = 1)
bank_data <- bank_data[sapply(bank_data, is.numeric)]

# (ii) Check multivariate normality for bank data
mvn_bank <- mvn(data = bank_data, mvn_test = "hz")
print(mvn_bank$multivariateNormality)

# (i) & (iii) Yearly Ranking and Trajectory
# PCA on full dataset to get projection plane
res_pca_bank <- PCA(bank_data, scale.unit = TRUE, graph = FALSE)

# Visualize trajectory on the PCA plane
# Extract bank names and years from row names (e.g., "ALD7" -> "ALD" and "7")
bank_names <- gsub("[0-9]", "", rownames(bank_data))
fviz_pca_ind(res_pca_bank, 
             geom = c("point", "text"), 
             habillage = as.factor(bank_names),
             addEllipses = FALSE) +
  geom_path(aes(group = bank_names), alpha = 0.5) +
  labs(title = "Trajectory of Banks (1996-2000) on PCA Projection Plane")























# ==========================================
# PART 2: CRIMES ON WOMEN DATASET
# ==========================================

# 1. Load Data [cite: 11]
# ------------------------------------------
crimes <- read.csv("CrimesOnWomenData.csv", stringsAsFactors = FALSE)

# Function to perform analysis for a specific year
analyze_crime_year <- function(target_year) {
  cat(paste("\n========================================\n"))
  cat(paste("Analysis for Year:", target_year, "\n"))
  cat(paste("========================================\n"))
  
  # Filter data for the specific year
  data_year <- subset(crimes, Year == target_year)
  
  # Check if data exists
  if(nrow(data_year) == 0) {
    cat("No data found for this year.\n")
    return(NULL)
  }
  
  # Prepare data: Set State as row names and remove non-numeric columns
  # Columns 4 to 10 contain the crime stats (Rape, K&A, DD, etc.) [cite: 13]
  crime_features <- data_year[, 4:10]
  rownames(crime_features) <- data_year$State
  
  # Standardize the data
  crime_scaled <- scale(crime_features)
  
  # --------------------------------------
  # (a) Hierarchical Clustering (Avg & Single)
  # --------------------------------------
  d_crime <- dist(crime_scaled)
  hc_avg <- hclust(d_crime, method = "average")
  hc_single <- hclust(d_crime, method = "single")
  
  # Plot Dendrograms 
  par(mfrow = c(1, 2))
  plot(hc_avg, main = paste("Avg Linkage -", target_year), xlab = "", cex = 0.6)
  rect.hclust(hc_avg, k = 5, border = "blue")
  
  plot(hc_single, main = paste("Single Linkage -", target_year), xlab = "", cex = 0.6)
  rect.hclust(hc_single, k = 5, border = "blue")
  par(mfrow = c(1, 1))
  
  # Cut tree for 5 clusters (to match K-means request)
  cut_avg <- cutree(hc_avg, k = 5)
  
  # --------------------------------------
  # (b) K-Means Clustering (K=5) [cite: 15]
  # --------------------------------------
  set.seed(123)
  km_crime <- kmeans(crime_scaled, centers = 5, nstart = 25)
  
  # --------------------------------------
  # (c) Compare Hierarchical vs K-Means [cite: 16, 17]
  # --------------------------------------
  # Reuse the compute_traces function defined in Part 1
  stats_hc <- compute_traces(crime_scaled, cut_avg)
  stats_km <- c(Trace_W = km_crime$tot.withinss, Trace_B = km_crime$betweenss)
  
  comp_tab <- rbind(HC_Average = stats_hc, K_Means = stats_km)
  print(comp_tab)
  
  # Print cluster members for K-means to observe patterns
  cat("\nK-Means Cluster Composition (States):\n")
  print(split(rownames(crime_scaled), km_crime$cluster))
}

# Run analysis for the first year (2001) and the last year (2021)
# to observe changes in patterns (Question d) [cite: 18]
analyze_crime_year(2001)
analyze_crime_year(2021)

# To see full year-wise trends, you could loop through all years:
# years <- unique(crimes$Year)
# for(y in years) { analyze_crime_year(y) }






















# Load necessary libraries
library(sm)      # For bivariate density
library(ggplot2) # For visualization
library(kdensity)

# Load the dataset
chd_data <- read.csv("CHD.csv")

# Split the groups
group0 <- subset(chd_data, TenYearCHD == 0)
group1 <- subset(chd_data, TenYearCHD == 1)

# Variables of interest
vars <- c("totChol", "sysBP", "diaBP")

# Simple k-NN density function
knn_density <- function(x, data, k) {
  n <- length(data)
  dist <- sapply(x, function(val) sort(abs(val - data))[k])
  return(k / (2 * n * dist))
}

# Example for totChol (Group 1) with different k values
x_grid <- seq(min(chd_data$totChol, na.rm=T), max(chd_data$totChol, na.rm=T), length.out=200)
k_vals <- c(10, 30, 50)

plot(x_grid, knn_density(x_grid, group1$totChol, k=30), type="l", main="k-NN Density (totChol)")

# 1. Clear any existing plot settings
dev.off() 

# 2. Re-set the grid and reduce margins
# mar = c(bottom, left, top, right)
par(mfrow=c(2,2), mar=c(4, 4, 2, 1)) 

# 3. Run the loop for different kernels as per Lab Part A(ii) 
kernels <- c("gaussian", "rectangular", "triangular", "epanechnikov")

for(k in kernels) {
  plot(density(group1$totChol, kernel = k, na.rm=TRUE), 
       main=paste("Kernel:", k),
       cex.main=0.8) # Shrinks title text to fit better
}

# (B) Visual Comparison
ggplot(chd_data, aes(x=totChol, fill=as.factor(TenYearCHD))) +
  geom_density(alpha=0.5) +
  labs(title="Density Comparison: totChol", fill="CHD Risk")

# (C) Tail Probabilities (P(X > threshold))
thresholds <- c(200, 240, 280)
tail_probs <- sapply(thresholds, function(t) {
  p0 <- mean(group0$totChol > t, na.rm=TRUE)
  p1 <- mean(group1$totChol > t, na.rm=TRUE)
  c(Threshold = t, Group0 = p0, Group1 = p1)
})
print(t(tail_probs))

# (D) Bivariate Gaussian Kernel Estimate
library(sm)

# Extract data for Group 1 (or combined)
biv_data <- na.omit(group1[, c("sysBP", "diaBP")])

# Create Surface Plot
sm.density(biv_data, display="persp", 
           xlab="Systolic BP", ylab="Diastolic BP", zlab="Density",
           props=c(75, 50, 25), col="lightblue")