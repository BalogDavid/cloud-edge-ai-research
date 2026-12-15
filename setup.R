
# Cloud and Edge AI Research
# Environment setup

# Install renv if it is not already installed
if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}

# Initialize the project environment
renv::init()

# Display R version
R.version.string

# Display project library
.libPaths()
