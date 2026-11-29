# =============================================================================
# 99_packages.R — Package Manifest Template
# =============================================================================
# PURPOSE:
#   Define, install (if missing), and load all R packages this project needs.
#   Source this file at the start of any session — it is safe to re-source.
#
# USAGE:
#   source("Projects/{Name}/Scripts/99_packages.R")
#   # or via _codex_init.R (which sources this automatically)
#
# INSTRUCTIONS:
#   1. Copy this template to Projects/{Name}/Scripts/99_packages.R
#   2. Edit the PACKAGES vector to list this project's actual dependencies
#   3. Add any special installation instructions below (GitHub packages, etc.)
#   4. Source this file before running any analysis scripts
#
# MAINTENANCE:
#   When you add a new package dependency to a script, add it here too.
#   This file is the single source of truth for the project's R dependencies.
# =============================================================================

# --- Core Dependencies --------------------------------------------------------
# List ALL packages this project requires. Keep alphabetical for readability.

PACKAGES <- c(
  # Data wrangling
  "dplyr",
  "tidyr",
  "readr",
  "haven",       # .sav file import

  # Analysis
  "lme4",        # mixed models
  "lmerTest",    # p-values for lme4
  "psych",       # reliability (alpha, omega), describe()

  # Visualization
  "ggplot2",
  "patchwork",   # combine ggplot panels

  # Reporting
  "knitr",
  "kableExtra",

  # Project utilities
  "here"         # robust relative paths
  # Add project-specific packages below ↓
)

# --- Install Missing Packages -------------------------------------------------

install_if_missing <- function(pkgs) {
  missing <- pkgs[!sapply(pkgs, requireNamespace, quietly = TRUE)]
  if (length(missing) > 0) {
    message("Installing missing packages: ", paste(missing, collapse = ", "))
    install.packages(missing, repos = "https://cloud.r-project.org")
  }
}

install_if_missing(PACKAGES)

# --- GitHub / Non-CRAN Packages -----------------------------------------------
# Install from GitHub if needed. Comment out if unused.

# if (!requireNamespace("packagename", quietly = TRUE)) {
#   if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
#   remotes::install_github("username/packagename")
# }

# --- Load All Packages --------------------------------------------------------

invisible(lapply(PACKAGES, library, character.only = TRUE))

message("All packages loaded: ", paste(PACKAGES, collapse = ", "))

# --- Session Info (optional, useful for debugging) ----------------------------
# Uncomment to print R version and package versions at load time.
# sessionInfo()

# =============================================================================
# END OF 99_packages.R
# =============================================================================
