"""
Telecom KPI Reporting Automation Script

This script uses synthetic data to demonstrate:
- Data loading
- Data cleaning
- KPI calculation
- Dashboard-ready report creation

No real company, customer, employer, or confidential data is used.
"""

import pandas as pd
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parents[1]
DATA_PATH = BASE_DIR / "data" / "sample_telecom_kpi_data.csv"
OUTPUT_PATH = BASE_DIR / "data" / "telecom_kpi_summary.csv"


def load_data(path: Path) -> pd.DataFrame:
    """Load sample telecom KPI data."""
    return pd.read_csv(path)


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    """Clean and standardize telecom KPI data."""
    df = df.copy()

    text_columns = ["region", "plan_type", "churned", "risk_segment"]
    for col in text_columns:
        df[col] = df[col].astype(str).str.strip()

    df = df.drop_duplicates(subset=["customer_id", "report_month"])

    numeric_columns = [
        "monthly_charge",
        "billing_issue_count",
        "network_uptime_pct",
        "service_issue_count",
    ]
    for col in numeric_columns:
        df[col] = pd.to_numeric(df[col], errors="coerce").fillna(0)

    df["is_churned"] = df["churned"].eq("Yes").astype(int)

    return df


def build_region_summary(df: pd.DataFrame) -> pd.DataFrame:
    """Create a region-level KPI summary."""
    summary = (
        df.groupby("region")
        .agg(
            total_customers=("customer_id", "count"),
            churned_customers=("is_churned", "sum"),
            avg_monthly_charge=("monthly_charge", "mean"),
            avg_network_uptime_pct=("network_uptime_pct", "mean"),
            total_billing_issues=("billing_issue_count", "sum"),
            total_service_issues=("service_issue_count", "sum"),
        )
        .reset_index()
    )

    summary["churn_rate_pct"] = (
        summary["churned_customers"] / summary["total_customers"].replace(0, pd.NA) * 100
    ).round(2)

    summary["avg_monthly_charge"] = summary["avg_monthly_charge"].round(2)
    summary["avg_network_uptime_pct"] = summary["avg_network_uptime_pct"].round(2)

    return summary


def main() -> None:
    df = load_data(DATA_PATH)
    cleaned_df = clean_data(df)
    summary_df = build_region_summary(cleaned_df)

    summary_df.to_csv(OUTPUT_PATH, index=False)

    print("Telecom KPI report generated.")
    print(f"Summary file saved to: {OUTPUT_PATH}")
    print("\nRegion KPI Summary:")
    print(summary_df.to_string(index=False))


if __name__ == "__main__":
    main()
