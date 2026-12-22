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