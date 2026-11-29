# =============================================================================
# _codex_init.R — Session Bootstrap Template
# =============================================================================
# PURPOSE:
#   One-shot session setup for Codex / Claude Code. Source this file at the
#   start of any R session to orient to the project, load dependencies,
#   and confirm the environment is ready for analysis.
#
# USAGE:
#   source("Projects/{Name}/Scripts/_codex_init.R")
#
# INSTRUCTIONS:
#   1. Copy this template to Projects/{Name}/Scripts/_codex_init.R
#   2. Replace all {PLACEHOLDERS} with project-specific values
#   3. Run once at the start of each Codex session
# =============================================================================

# --- 0. Project Identity -------------------------------------------------------

PROJECT_NAME   <- "{PROJECT_NAME}"          # e.g., "Extremity"
PROJECT_LINE   <- "{RESEARCH_LINE}"         # e.g., "Extremity"
STUDY_PREFIX   <- "{STUDY_PREFIX}"          # e.g., "attitudes" or "aliens" or "cw_s1"

# VAULT_ROOT is derived automatically when Codex starts from the vault root.
# If you are running this interactively (not via Codex), set VAULT_ROOT manually:
#   VAULT_ROOT <- "/absolute/path/to/EmpiricalBrain"
# Otherwise, leave this as-is — getwd() will be the vault root.
VAULT_ROOT     <- getwd()

cat("======================================================\n")
cat(" Project:    ", PROJECT_NAME, "\n")
cat(" Line:       ", PROJECT_LINE, "\n")
cat(" Study:      ", STUDY_PREFIX, "\n")
cat(" Vault root: ", VAULT_ROOT, "\n")
cat("======================================================\n\n")

# --- 1. Working Directory ------------------------------------------------------
# Set to project ROOT (not Scripts/) so all relative paths resolve correctly.
# Convention: setwd to Projects/{Name}/, then use "Scripts/", "Data/raw/", etc.

PROJECT_ROOT <- file.path(VAULT_ROOT, "Projects", PROJECT_NAME)
SCRIPTS_DIR  <- file.path(PROJECT_ROOT, "Scripts")
DATA_RAW     <- file.path(PROJECT_ROOT, "Data", "raw")
DATA_CLEANED <- file.path(PROJECT_ROOT, "Data", "cleaned")
DATA_ANALYSIS <- file.path(PROJECT_ROOT, "Data", "analysis")
OUTPUTS_DIR  <- file.path(PROJECT_ROOT, "Outputs")
FIGURES_DIR  <- file.path(OUTPUTS_DIR, "figures")

setwd(PROJECT_ROOT)
cat("Working directory set to:", getwd(), "\n\n")

# --- 2. renv (if applicable) ---------------------------------------------------
# If this project uses renv for snapshot reproducibility, restore it now.
# Comment out if the project does not use renv.

if (file.exists(file.path(PROJECT_ROOT, "renv.lock")) ||
    file.exists(file.path(SCRIPTS_DIR, "renv.lock"))) {
  if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv")
  cat("renv.lock found — restoring package environment...\n")
  renv::restore(prompt = FALSE)
  cat("renv restore complete.\n\n")
} else {
  cat("No renv.lock found. Proceeding with 99_packages.R.\n\n")
}

# --- 3. Load Packages ----------------------------------------------------------
# Source 99_packages.R to install missing packages and load all dependencies.

packages_script <- file.path(SCRIPTS_DIR, "99_packages.R")
if (file.exists(packages_script)) {
  cat("Sourcing 99_packages.R...\n")
  source(packages_script)
  cat("Packages loaded.\n\n")
} else {
  cat("WARNING: 99_packages.R not found at", packages_script, "\n")
  cat("Create it from the template at _System/Templates/99_packages.R\n\n")
}

# --- 4. Source Utility Functions -----------------------------------------------
# If a 99_utils.R exists, source it for shared helper functions.

utils_script <- file.path(SCRIPTS_DIR, "99_utils.R")
if (file.exists(utils_script)) {
  cat("Sourcing 99_utils.R...\n")
  source(utils_script)
  cat("Utilities loaded.\n\n")
}

# --- 5. Verify Data Availability -----------------------------------------------
# Quick check that expected data files exist. Adjust filenames as needed.

expected_files <- c(
  file.path(DATA_RAW,      paste0(STUDY_PREFIX, "_raw.csv")),
  file.path(DATA_CLEANED,  paste0(STUDY_PREFIX, "_clean.Rds")),
  file.path(DATA_ANALYSIS, paste0(STUDY_PREFIX, "_analysis.Rds"))
)

cat("Data file availability:\n")
for (f in expected_files) {
  exists_flag <- if (file.exists(f)) "✓" else "✗ MISSING"
  cat(sprintf("  [%s] %s\n", exists_flag, basename(f)))
}
cat("\n")

# --- 6. Session Summary --------------------------------------------------------

cat("------------------------------------------------------\n")
cat("Session ready. Pipeline scripts:\n")

scripts <- sort(list.files(SCRIPTS_DIR, pattern = "^[0-9]{2}_.*\\.R$"))
if (length(scripts) > 0) {
  for (s in scripts) cat("  •", s, "\n")
} else {
  cat("  (No numbered pipeline scripts found yet)\n")
}

cat("\nKey paths:\n")
cat("  PROJECT_ROOT:  ", PROJECT_ROOT, "\n")
cat("  DATA_RAW:      ", DATA_RAW, "\n")
cat("  DATA_ANALYSIS: ", DATA_ANALYSIS, "\n")
cat("  OUTPUTS_DIR:   ", OUTPUTS_DIR, "\n")
cat("------------------------------------------------------\n")

# =============================================================================
# END OF INIT SCRIPT — Begin analysis below or in numbered pipeline scripts
# =============================================================================
