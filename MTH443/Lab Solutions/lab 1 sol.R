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