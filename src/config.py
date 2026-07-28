from pathlib import Path

# Project Directories
PROJECT_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_ROOT / "data"
RAW_DATA = DATA_DIR / "raw" / "dataset.csv"
PROCESSED_DATA = DATA_DIR / "processed" / "spotify_clean.csv"
LOG_DIR = PROJECT_ROOT / "logs"
LOG_FILE = LOG_DIR / "etl_pipeline.log"