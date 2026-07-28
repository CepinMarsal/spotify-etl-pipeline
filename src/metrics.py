import pandas as pd

def generate_metrics(before_df, after_df):
    return {
        "rows_before": len(before_df),
        "rows_after": len(after_df),
        "rows_removed": len(before_df) - len(after_df),
        "columns_after": len(after_df.columns)
    }