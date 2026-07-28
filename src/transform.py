import pandas as pd

def transform_dataset(df):
    df = df.copy()
    if "Unnamed: 0" in df.columns:
        df.drop(
            columns=["Unnamed: 0"],
            inplace=True
        )

    df.drop_duplicates(inplace=True)

    critical_columns = ["track_id","track_name","artists","track_genre"]

    df.dropna(
        subset=critical_columns,
        inplace=True
    )

    return df