#!/usr/bin/env bash
# Standardize notebook names and folder structure (history preserved via git mv).
set -euo pipefail
cd "$(dirname "$0")"

mv_safe() {
  if [[ -e "$1" ]]; then
    git mv -- "$1" "$2"
    echo "renamed: $1 -> $2"
  else
    echo "skip (missing): $1"
  fi
}

# Folders
mkdir -p src
mv_safe "scripts/.gitkeep" "src/.gitkeep"
rmdir scripts 2>/dev/null || true

# Notebooks (workflow order)
mv_safe "notebooks/eda.ipynb"                                            "notebooks/01_exploratory_analysis.ipynb"
mv_safe "notebooks/Exploratory Data Analysis & Data Preprocessing.ipynb" "notebooks/02_data_preprocessing.ipynb"
mv_safe "notebooks/MLP_preprocessing_data.ipynb"                         "notebooks/03_mlp_preprocessing.ipynb"
mv_safe "notebooks/logistic_regression_baseline.ipynb"                   "notebooks/04_logistic_regression_baseline.ipynb"
mv_safe "notebooks/regularised_logistic_regression.ipynb"                "notebooks/05_regularised_logistic_regression.ipynb"
mv_safe "notebooks/Random Forest SSDM.ipynb"                             "notebooks/06_random_forest_ssdm.ipynb"
mv_safe "notebooks/Random Forrest JSDM.ipynb"                            "notebooks/07_random_forest_jsdm.ipynb"
mv_safe "notebooks/Random_Forrest_Evaluation.ipynb"                      "notebooks/08_random_forest_evaluation.ipynb"
mv_safe "notebooks/XGBoost SSDM.ipynb"                                   "notebooks/09_xgboost_ssdm.ipynb"
mv_safe "notebooks/XGBoost JSDM.ipynb"                                   "notebooks/10_xgboost_jsdm.ipynb"
mv_safe "notebooks/XGBoost_Evaluation.ipynb"                             "notebooks/11_xgboost_evaluation.ipynb"
mv_safe "notebooks/MLP.ipynb"                                            "notebooks/12_mlp_ssdm_vs_jsdm.ipynb"

echo "Done."
