# ==============================================================================
# MTH443: Quiz 1 Solution Code
# ==============================================================================

# --- Setup and Data Loading ---

# Check if required packages are installed, install if missing
if(!require(ggplot2)) install.packages("ggplot2")
if(!require(ggfortify)) install.packages("ggfortify") # Useful for PCA plots
library(ggplot2)
library(ggfortify)

# Load the dataset
# Ensure 'us_crime_data.csv' is in your current working directory
if(file.exists("us_crime_data.csv")) {
  crime_data <- read.csv("us_crime_data.csv")
} else {
  # Fallback for demonstration if file is missing (using USArrests as proxy structure)
  warning("File 'us_crime_data.csv' not found. Creating dummy data based on USArrests.")
  crime_data <- USArrests
  colnames(crime_data) <- c("Murder", "Assault", "UrbanPop", "Rape") # Placeholder names
  # Note: You must use your actual 'us_crime_data.csv' for the correct answer.
}

# Pre-processing: Set state names as row names (assuming 1st column is State)
# Adjust the column index [1] if the state name is in a different column.
if(class(crime_data[,1]) == "character") {
  rownames(crime_data) <- crime_data[,1]
  crime_data <- crime_data[,-1]
}

# Ensure we are using only numeric data for PCA
crime_data_numeric <- crime_data[sapply(crime_data, is.numeric)]

# ==============================================================================
# (a) PCA based 3-dimensional projection (Standardized Data)
# ==============================================================================
print("--- Part (a): PCA Projection ---")

# [cite_start]Perform PCA on standardized data (scale. = TRUE) [cite: 4]
pca_result <- prcomp(crime_data_numeric, center = TRUE, scale. = TRUE)

# Show summary of PCA
summary(pca_result)

# To visualize a "3-dimensional projection" on a 2D screen/paper, we typically
# plot the pairwise components (PC1 vs PC2, PC1 vs PC3, PC2 vs PC3).

# Extract PCA scores
pca_scores <- as.data.frame(pca_result$x)

# Plot 1: PC1 vs PC2 (Main projection)
p1 <- ggplot(pca_scores, aes(x = PC1, y = PC2, label = rownames(pca_scores))) +
  geom_point(color = "blue") +
  geom_text(vjust = 1.5, size = 3) +
  ggtitle("PCA Projection: PC1 vs PC2") +
  theme_minimal()
print(p1)

# Plot 2: PC1 vs PC3 (To see the 3rd dimension)
p2 <- ggplot(pca_scores, aes(x = PC1, y = PC3, label = rownames(pca_scores))) +
  geom_point(color = "red") +
  geom_text(vjust = 1.5, size = 3) +
  ggtitle("PCA Projection: PC1 vs PC3") +
  theme_minimal()
print(p2)

# Alternative: If you have the 'scatterplot3d' library, you can generate a real 3D plot:
# library(scatterplot3d)
# scatterplot3d(pca_scores$PC1, pca_scores$PC2, pca_scores$PC3, labels = rownames(pca_scores))

# ==============================================================================
# (b) Detect outliers
# ==============================================================================
print("--- Part (b): Outlier Detection ---")

# Outliers are typically points far from the origin (0,0) in the PCA plots.
# We calculate the distance of each point from the center in the PCA space.
pca_scores$distance <- sqrt(pca_scores$PC1^2 + pca_scores$PC2^2)

# Sort by distance to find the furthest points
outliers <- pca_scores[order(-pca_scores$distance), ]

# Print top 5 potential outliers
print("Top 5 potential outliers (furthest from origin on PC1/PC2):")
print(head(rownames(outliers), 5))
# [cite: 5]

# ==============================================================================
# (c) Scree plot and Number of Principal Components
# ==============================================================================
print("--- Part (c): Scree Plot ---")

# Generate Scree Plot
screeplot(pca_result, type = "lines", main = "Scree Plot")
# [cite: 6]

# Suggest number of PCs:
# We look for the "elbow" in the plot.
# Calculate variance explained
var_explained <- pca_result$sdev^2
prop_var <- var_explained / sum(var_explained)

print("Proportion of Variance Explained by each PC:")
print(round(prop_var, 4))

# Usually, we select PCs that explain a cumulative variance of ~80-90% or where the scree plot flattens.
# (You will need to write your suggestion based on the plot output).

# ==============================================================================
# (d) Proportion of total sample variation by first 3 PCs
# ==============================================================================
print("--- Part (d): Variation by first 3 PCs ---")

# Calculate cumulative proportion
cum_prop <- cumsum(prop_var)

# Get value for PC3
prop_3 <- cum_prop[3]

print(paste("Proportion of total sample variation captured by first 3 PCs:", round(prop_3, 4)))
# [cite: 7]

# ==============================================================================
# (e) Correlation between first PC and variable "assault"
# ==============================================================================
print("--- Part (e): Correlation (PC1 vs Assault) ---")

# Extract PC1
pc1 <- pca_result$x[, 1]

# Find the 'assault' column (handling case sensitivity)
assault_col_name <- grep("assault", colnames(crime_data_numeric), ignore.case = TRUE, value = TRUE)

if(length(assault_col_name) > 0) {
  assault_values <- crime_data_numeric[[assault_col_name]]
  
  # Calculate correlation
  correlation <- cor(pc1, assault_values)
  print(paste("Correlation between PC1 and", assault_col_name, ":", round(correlation, 4)))
} else {
  warning("Column 'assault' not found. Please check column names in CSV.")
}
# [cite: 8]

# ==============================================================================
# (f) Hierarchical Clustering (Complete Linkage, 5 Clusters)
# ==============================================================================
print("--- Part (f): Hierarchical Clustering ---")

# 1. Compute Distance Matrix (Euclidean)
dist_matrix <- dist(scale(crime_data_numeric), method = "euclidean")

# 2. Perform Hierarchical Clustering (Complete Linkage)
hc_complete <- hclust(dist_matrix, method = "complete")

# 3. Plot Dendrogram
plot(hc_complete, main = "Dendrogram (Complete Linkage)", xlab = "States", sub = "")
rect.hclust(hc_complete, k = 5, border = "red") # Box the 5 clusters

# 4. Partition into 5 clusters
clusters <- cutree(hc_complete, k = 5)

# 5. List states in each cluster
print("States partitioned into 5 clusters:")
cluster_list <- split(names(clusters), clusters)

for(i in 1:5) {
  cat(paste0("\nCluster ", i, ":\n"))
  print(cluster_list[[i]])
}
# [cite: 9]