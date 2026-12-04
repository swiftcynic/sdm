"""Single source of truth for project file locations.

Every path is absolute and anchored to the repository root, so notebooks work
whether Jupyter is started from the repo root or from ``notebooks/``.

Notebooks load this module with the bootstrap snippet at the top of their
first code cell:

    import sys
    from pathlib import Path
    PROJECT_ROOT = next(p for p in [Path.cwd(), *Path.cwd().parents] if (p / 'src' / 'paths.py').exists())
    if str(PROJECT_ROOT) not in sys.path:
        sys.path.insert(0, str(PROJECT_ROOT))
    from src import paths
"""

from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]

# Data
DATA_DIR = PROJECT_ROOT / "data"
RAW_DIR = DATA_DIR / "raw"                      # Kaggle train.csv / test.csv
PROCESSED_DIR = DATA_DIR / "processed"
JSDM_DATA_DIR = PROCESSED_DIR / "jsdm"           # train.csv, test.csv  (02 → 05, 07, 08, 10, 11)
SSDM_DATA_DIR = PROCESSED_DIR / "ssdm"           # <species>/train.csv, test.csv  (02 → 05, 06, 08, 09, 11)
MLP_DATA_DIR = PROCESSED_DIR / "mlp"             # X/Y_train/test.npy, species_list.csv  (03 → 12)
INFER_PATH = PROCESSED_DIR / "infer.csv"         # unlabelled Kaggle test set  (02 → 05)

# Fitted artefacts
MODELS_DIR = PROJECT_ROOT / "models"
PREPROCESSORS_DIR = MODELS_DIR / "preprocessors"

# Outputs
REPORTS_DIR = PROJECT_ROOT / "reports"           # evaluation tables
FIGURES_DIR = REPORTS_DIR / "figures"            # saved plots
