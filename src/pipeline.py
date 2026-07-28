from config import RAW_DATA
from config import PROCESSED_DATA
from extract import extract_data
from validate import validate_dataset
from transform import transform_dataset
from metrics import generate_metrics
from load import save_csv

def main():
    print("Spotify ETL Pipeline")

    # Extract
    raw_df = extract_data(RAW_DATA)

    # Validation
    report = validate_dataset(raw_df)
    print("\nValidation Report")
    print(report)

    # Transform
    clean_df = transform_dataset(raw_df)

    # Metrics
    metrics = generate_metrics(raw_df, clean_df)
    print("\nETL Metrics")
    print(metrics)

    # Load
    save_csv(clean_df, PROCESSED_DATA)
    print("\nPipeline completed successfully!")

if __name__ == "__main__":
    main()