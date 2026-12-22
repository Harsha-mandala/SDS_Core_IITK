# MTH441 Assignment 2 - RData File Generation
# Roll No: 230628
# Version 4: Added Downsampling to fix Class Imbalance

# --- 1. Load Required Libraries ---
library(imager)
library(dplyr)
library(stringr)

# --- 2. Set File Paths ---
base_path <- "D:/Sem Courses/SEM 5/MTH441/assign2/archive/Multi_Label_dataset"
csv_file_path <- file.path(base_path, "train.csv")
images_folder_path <- file.path(base_path, "images")
output_rdata_file <- "230628.RData"

# --- 3. Define Required Functions (as per assignment) ---

# Object 1: make_feature()
# (Unchanged from v3: includes mean and standard deviation)
make_feature <- function(poster) {
  # Get R, G, B channels as numeric vectors
  r_vals <- as.vector(poster[,,,1])
  g_vals <- as.vector(poster[,,,2])
  b_vals <- as.vector(poster[,,,3])
  
  # Calculate mean value for each color channel
  mean_r <- mean(r_vals, na.rm = TRUE)
  mean_g <- mean(g_vals, na.rm = TRUE)
  mean_b <- mean(b_vals, na.rm = TRUE)
  
  # Calculate Standard Deviation (Contrast)
  sd_r <- sd(r_vals, na.rm = TRUE)
  sd_g <- sd(g_vals, na.rm = TRUE)
  sd_b <- sd(b_vals, na.rm = TRUE)
  
  # Handle cases where SD is NA (e.g., solid color image)
  if (is.na(sd_r)) sd_r <- 0
  if (is.na(sd_g)) sd_g <- 0
  if (is.na(sd_b)) sd_b <- 0
  
  # Return the expanded feature vector
  return(c(intercept = 1, 
           mean_r = mean_r, mean_g = mean_g, mean_b = mean_b,
           sd_r = sd_r, sd_g = sd_g, sd_b = sd_b))
}

# Object 3: class_prob()
# (Unchanged)
class_prob <- function(lin_pred) {
  prob <- (1 + exp(-lin_pred))^(-1)
  return(prob)
}

# Object 4: classify()
# (Unchanged)
classify <- function(p_i) {
  return(ifelse(p_i > 0.5, "1", "0"))
}

# --- 4. Load and Process Data ---

cat("Loading and processing train.csv...\n")
full_data <- read.csv(csv_file_path)

processed_data <- full_data %>%
  mutate(
    First_Genre = str_extract(Genre, "[A-Za-z-]+")
  ) %>%
  filter(First_Genre %in% c("Comedy", "Thriller")) %>%
  mutate(
    Label = ifelse(First_Genre == "Thriller", 1, 0)
  ) %>%
  select(Id, Label)

cat("Original dataset stats:\n")
cat(sprintf("Found %d relevant movies (%d Comedy, %d Thriller).\n",
            nrow(processed_data),
            sum(processed_data$Label == 0),
            sum(processed_data$Label == 1)))

# --- 4b. *** NEW: Balance the Dataset via Downsampling *** ---

# Separate the two classes
thriller_data <- processed_data %>% filter(Label == 1)
comedy_data <- processed_data %>% filter(Label == 0)

n_thrillers <- nrow(thriller_data)
n_comedies <- nrow(comedy_data)

if (n_thrillers == 0) {
  cat("Error: No 'Thriller' movies found. Cannot balance dataset.\n")
  balanced_processed_data <- processed_data # Will be empty
} else if (n_comedies < n_thrillers) {
  cat("Warning: More thrillers than comedies. Sampling thrillers.\n")
  thriller_data_sampled <- thriller_data %>% sample_n(n_comedies)
  balanced_processed_data <- bind_rows(thriller_data_sampled, comedy_data)
} else {
  cat(sprintf("Balancing dataset by sampling %d 'Comedy' movies to match %d 'Thriller' movies.\n", n_thrillers, n_thrillers))
  
  # Set a seed for reproducibility (so you get the same 'random' sample)
  # Using your roll number is a good seed!
  set.seed(230628) 
  
  # Randomly sample the majority class (Comedy)
  comedy_data_sampled <- comedy_data %>% sample_n(n_thrillers)
  
  # Combine the two balanced sets
  balanced_processed_data <- bind_rows(thriller_data, comedy_data_sampled)
}

# Shuffle the combined dataset so the model sees a random order
balanced_processed_data <- balanced_processed_data %>% sample_n(nrow(.))

cat(sprintf("New balanced dataset size: %d movies.\n", nrow(balanced_processed_data)))

# --- 5. Create Feature Matrix (X) and Label Vector (y) ---

cat("Generating feature matrix... This may take a few minutes.\n")

feature_list <- list()
label_vector <- numeric()

# *** UPDATED: Loop over the new 'balanced_processed_data' data frame ***
for (i in seq_len(nrow(balanced_processed_data))) {
  movie_id <- balanced_processed_data$Id[i]
  movie_label <- balanced_processed_data$Label[i]
  image_file <- paste0(movie_id, ".jpg")
  image_path <- file.path(images_folder_path, image_file)
  
  poster_image <- tryCatch({
    load.image(image_path)
  }, error = function(e) {
    cat(sprintf("Warning: Could not load image %s. Skipping.\n", image_file))
    return(NULL)
  })
  
  if (!is.null(poster_image)) {
    poster_image_resized <- resize(poster_image, size_x = 100, size_y = 100)
    features <- make_feature(poster_image_resized) 
    feature_list[[length(feature_list) + 1]] <- features
    label_vector <- c(label_vector, movie_label)
  }
}

X <- do.call(rbind, feature_list)
y <- label_vector

if (is.null(X) || nrow(X) == 0) {
  cat("Error: No features were generated. Cannot train model.\n")
} else {
  cat(sprintf("Successfully processed %d images.\n", nrow(X)))
  
  # --- 6. Train Model and Get beta_hat ---
  
  cat("Training logistic regression model (on balanced data)...\n")
  
  model_fit <- glm(y ~ X - 1, family = binomial(link = "logit"))
  
  # Object 2: beta_hat
  beta_hat <- coef(model_fit)
  
  cat("Model training complete.\n")
  print("Fitted Coefficients (beta_hat):")
  print(beta_hat)
  
  # --- 7. Save All 4 Objects to .RData file ---
  
  cat(sprintf("Saving objects to %s...\n", output_rdata_file))
  
  objects_to_save <- c("make_feature", "beta_hat", "class_prob", "classify")
  
  save(list = objects_to_save, file = output_rdata_file)
  
  cat(sprintf("Done! Your file '%s' has been created.\n", output_rdata_file))
  cat("Test this new file. Your p_i values should be much more responsive now!\n")
}