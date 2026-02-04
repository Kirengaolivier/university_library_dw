import pandas as pd
from sqlalchemy import create_engine

# ==============================
# DATABASE CONNECTION
# ==============================
engine = create_engine(
    "mysql+pymysql://root@localhost/university_library_dw"
)

# ==============================
# EXTRACT
# ==============================
books_df = pd.read_csv("09_Source_Data/book_transactions.csv")
digital_df = pd.read_excel("09_Source_Data/digital_usage.xlsx")
rooms_df = pd.read_csv("09_Source_Data/room_bookings.csv")

# ==============================
# TRANSFORM – BOOK TRANSACTIONS
# ==============================

department_map = {
    "CS": "Computer Science",
    "CompSci": "Computer Science",
    "Computer Science": "Computer Science",
    "ENG": "Engineering",
    "Engr": "Engineering",
    "Engineering": "Engineering"
}

books_df["department"] = books_df["department"].replace(department_map)

books_df["checkout_date"] = pd.to_datetime(
    books_df["checkout_date"], errors="coerce"
    .dt.strftime('%Y-%m-%d')
)
books_df["return_date"] = pd.to_datetime(
    books_df["return_date"], errors="coerce"
    .dt.strftime('%Y-%m-%d')
)

books_df["loan_duration_days"] = (
    books_df["return_date"] - books_df["checkout_date"]
).dt.days

books_df.drop_duplicates(
    subset=["student_id", "book_isbn", "checkout_date"],
    inplace=True
)

# ==============================
# TRANSFORM – DIGITAL USAGE
# ==============================

digital_df["usage_date"] = pd.to_datetime(
    digital_df["Date"], errors="coerce"
    .dt.strftime('%Y-%m-%d')
)

digital_df["resource_type"] = (
    digital_df["ResourceType"]
    .str.strip()
    .str.lower()
    .str.title()
)

# digital_df["download_count"] = (
#     digital_df["DownloadCount"]
#     .astype(str)
#     .str.replace(",", "")
#     .astype(int)
# )

# digital_df["duration_minutes"] = pd.to_numeric(
#     digital_df["Duration_Minutes"], errors="coerce"
# )

digital_df.drop_duplicates(inplace=True)

# ==============================
# TRANSFORM – ROOM BOOKINGS
# ==============================

rooms_df["booking_date"] = pd.to_datetime(
    rooms_df["BookingDate"], errors="coerce"
    .dt.strftime('%Y-%m-%d')
)

rooms_df["student_id"] = rooms_df["student_id"].fillna("Unknown")


rooms_df["room_number"] = (
    rooms_df["room_number"]
    .str.replace("-", "")
    .str.replace("Room", "")
    .str.upper()
)

rooms_df.drop_duplicates(
    subset=["room_number", "booking_date", "time_slot"],
    inplace=True
)

# ==============================
# LOAD TO STAGING TABLES
# ==============================

books_df.to_sql(
    "stg_book_transactions", engine,
    if_exists="replace", index=False
)

digital_df.to_sql(
    "stg_digital_usage", engine,
    if_exists="replace", index=False
)

rooms_df.to_sql(
    "stg_room_bookings", engine,
    if_exists="replace", index=False
)

print("ETL process completed successfully.")
