# Species-Distribution-Model
DATA5925: Species Distribution Modeling

Repository structure
```text
Species-Distribution-Model/
│
├── data/
│   ├── raw/                                    # Kaggle train.csv / test.csv (local only, gitignored)
│   └── processed/                              # Generated, gitignored
│       ├── jsdm/                               # train.csv, test.csv           (from 02)
│       ├── ssdm/<species>/                     # train.csv, test.csv           (from 02)
│       ├── mlp/                                # X/Y_train/test.npy, species_list.csv (from 03)
│       └── infer.csv                           # unlabelled Kaggle test set    (from 02)
│
├── models/                                     # Generated, gitignored
│   ├── preprocessors/                          # fitted scalers (02, 03)
│   ├── jsdm/                                   # random_forest.joblib, xgb.json (07, 10)
│   └── ssdm/{random_forest,xgb}/               # one model per species (06, 09)
│
├── reports/                                    # Evaluation tables (08, 11)
│   └── figures/mlp/                            # MLP plots (12)
│
├── notebooks/                                  # Numbered in workflow order
│   ├── 01_exploratory_analysis.ipynb           # Quick EDA on raw data
│   ├── 02_data_preprocessing.ipynb             # Split/standardize → JSDM & SSDM datasets (used by 05–11)
│   ├── 03_mlp_preprocessing.ipynb              # MLP-specific preprocessing → .npy arrays
│   ├── 04_logistic_regression_baseline.ipynb
│   ├── 05_regularised_logistic_regression.ipynb
│   ├── 06_random_forest_ssdm.ipynb
│   ├── 07_random_forest_jsdm.ipynb
│   ├── 08_random_forest_evaluation.ipynb
│   ├── 09_xgboost_ssdm.ipynb
│   ├── 10_xgboost_jsdm.ipynb
│   ├── 11_xgboost_evaluation.ipynb
│   └── 12_mlp_ssdm_vs_jsdm.ipynb
│
├── src/
│   └── paths.py                                # All file locations, anchored to the repo root
│
├── rename_project.sh                            # One-off script that applied this naming scheme
├── README.md
└── .gitignore
```

## Running the notebooks

1. Put the Kaggle `train.csv` and `test.csv` in `data/raw/` (read by 01, 03, 04). Notebook 02 downloads its own copy with `kagglehub`.
2. Run the notebooks in number order. Each one only needs the outputs of earlier ones:
   - `02` → `05`–`11` (tree models and regularised logistic regression)
   - `03` → `12` (MLP)
3. Paths come from `src/paths.py`, so notebooks work whether Jupyter is started from the repo root or from `notebooks/`.
