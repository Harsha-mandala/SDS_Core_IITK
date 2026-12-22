# MTH441 Assignment 1
# Roll No: 230628

# This script performs the following steps:
# 1. Loads the wine quality training data.
# 2. Defines a function 'make_model_matrix' that creates a design matrix
#    from input data, including main effects, polynomial terms, and interactions.
# 3. Fits a linear model to the training data using the transformations from step 2.
# 4. Extracts the model coefficients ('beta.hat').
# 5. Saves the function and coefficients into '230628.Rdata' as required.

# --- 1. Load Data ---
# Load the provided training dataset.
wine_data <- read.csv("wine_quality_train.csv")

# --- 2. Define the Model Matrix Function ---
# This function will be saved in the .Rdata file. It takes a 1000x12 test
# matrix and prepares it for prediction by applying the same transformations
# used on the training data.
make_model_matrix <- function(X.test) {
  # The input X.test is a matrix. It's best to convert it to a data frame
  # to work with R's formula interface, which simplifies creating interactions.
  # Ensure column names match the original training data for the formula to work.
  test_df <- as.data.frame(X.test)
  colnames(test_df) <- c(
    "fixed.acidity", "volatile.acidity", "citric.acid",
    "residual.sugar", "chlorides", "tartness",
    "free.sulfur.dioxide", "total.sulfur.dioxide",
    "density", "pH", "sulphates", "alcohol"
  )
  
  # Define the model formula. The goal is to capture non-linear relationships
  # and interactions that might improve predictive accuracy.
  # - `.` includes all original predictors.
  # - `I(alcohol^2)` adds a quadratic term for alcohol, as its effect on quality
  #   might not be linear.
  # - `alcohol:volatile.acidity` adds an interaction term.
  # - `fixed.acidity:volatile.acidity` is another plausible interaction.
  # The `model.matrix` function automatically creates the design matrix,
  # including an intercept term at the beginning.
  model_formula <- ~ . + I(alcohol^2) + alcohol:volatile.acidity + fixed.acidity:volatile.acidity
  
  # Generate and return the model matrix for the test data.
  X_new <- model.matrix(model_formula, data = test_df)
  
  return(X_new)
}

# --- 3. Fit the Linear Model ---
# We use the same formula defined within the function to train our linear model
# on the `wine_data` dataset. This ensures that the extracted coefficients
# will perfectly match the structure of the matrix created by `make_model_matrix`.
model_formula_train <- quality ~ . + I(alcohol^2) + alcohol:volatile.acidity + fixed.acidity:volatile.acidity

final_model <- lm(model_formula_train, data = wine_data)

# --- 4. Extract Coefficients ---
# Extract the estimated coefficients from the fitted model. This vector
# will be our 'beta.hat'.
beta.hat <- coef(final_model)

# --- 5. Save the .RData file ---
# As per the assignment instructions, save the 'make_model_matrix' function
# and the 'beta.hat' vector into a file named after the roll number.
save(make_model_matrix, beta.hat, file = "230628.Rdata")

# --- Verification (Optional) ---
# This part is just for checking and is not part of the final script's main goal.
# It confirms that the dimensions of the created matrix and the coefficient vector match.
print("Script execution complete.")
print(paste("File '230628.Rdata' has been created in your working directory."))
print(paste("Number of coefficients (beta.hat length):", length(beta.hat)))

# You can uncomment the following lines to verify the matrix dimensions.
# train_matrix_for_checking <- make_model_matrix(as.matrix(wine_data[, -13]))
# print(paste("Number of columns in created model matrix:", ncol(train_matrix_for_checking)))
