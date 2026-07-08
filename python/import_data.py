import pandas as pd
from sqlalchemy import create_engine


df = pd.read_csv(
    r"C:\Users\aqsaf\OneDrive\Desktop\Business-Data-Analysis-SQL\Dataset\sample_-_superstore (1) (1).csv",
    encoding="latin1"
)


df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_")
    .str.replace("/", "_")
    .str.replace("-", "_")
)


engine = create_engine(
    "mysql+pymysql://root:password@localhost/business_data_analysis"
)


df.to_sql(
    name="orders",
    con=engine,
    if_exists="replace",
    index=False
)

print("✅ Data imported successfully!")
print(f"Total rows imported: {len(df)}")