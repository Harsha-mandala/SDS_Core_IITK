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