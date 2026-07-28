import pandas as pd

def validate_dataset(df: pd.DataFrame):
    report = {
        "rows": len(df),
        "columns": len(df.columns),
        "duplicates": int(df.duplicated().sum()),
        "missing_values": int(df.isnull().sum().sum())
    }

    return report