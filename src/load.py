from pathlib import Path

def save_csv(df, filepath):
    Path(filepath).parent.mkdir(
        parents=True,
        exist_ok=True
    )

    df.to_csv(
        filepath,
        index=False
    )