import pandas as pd
from logger import logger

def extract_data(filepath):
    logger.info("Reading dataset...")
    df = pd.read_csv(filepath)
    logger.info(f"Dataset loaded ({len(df):,} rows)")
    return df