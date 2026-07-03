"""
clean_data.py
--------------
Gộp và làm sạch dữ liệu chuyến đi Cyclistic (12 tháng) để phục vụ phân tích.

Input : data/raw/*.csv          (dữ liệu gốc theo tháng)
Output: data/processed/cyclistic_clean.csv

Usage:
    python scripts/clean_data.py
"""

import glob
import pandas as pd

RAW_DATA_PATH = "data/raw/*.csv"
OUTPUT_PATH = "data/processed/cyclistic_clean.csv"


def load_raw_data(path: str) -> pd.DataFrame:
    """Đọc và gộp toàn bộ file CSV theo tháng thành một DataFrame."""
    files = sorted(glob.glob(path))
    if not files:
        raise FileNotFoundError(
            f"Không tìm thấy file dữ liệu tại {path}. "
            "Hãy tải dữ liệu và đặt vào data/raw/ (xem docs/02_prepare.md)."
        )
    df_list = [pd.read_csv(f) for f in files]
    df = pd.concat(df_list, ignore_index=True)
    print(f"Đã đọc {len(files)} file, tổng {len(df):,} dòng.")
    return df


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    """Làm sạch và bổ sung các cột cần thiết cho phân tích."""
    before = len(df)

    # Chuyển đổi kiểu dữ liệu thời gian
    df["started_at"] = pd.to_datetime(df["started_at"], errors="coerce")
    df["ended_at"] = pd.to_datetime(df["ended_at"], errors="coerce")

    # Loại bỏ dòng thiếu thông tin bắt buộc
    required_cols = ["started_at", "ended_at", "member_casual"]
    df = df.dropna(subset=required_cols)

    # Tạo cột ride_length (phút)
    df["ride_length_min"] = (df["ended_at"] - df["started_at"]).dt.total_seconds() / 60

    # Loại bỏ outliers: <= 0 phút hoặc > 1440 phút (24 giờ)
    df = df[(df["ride_length_min"] > 0) & (df["ride_length_min"] <= 1440)]

    # Tạo cột day_of_week (1 = Chủ nhật ... 7 = Thứ bảy)
    df["day_of_week"] = df["started_at"].dt.dayofweek.apply(lambda x: (x + 1) % 7 + 1)

    # Tạo cột month và season
    df["month"] = df["started_at"].dt.month
    season_map = {
        12: "Winter", 1: "Winter", 2: "Winter",
        3: "Spring", 4: "Spring", 5: "Spring",
        6: "Summer", 7: "Summer", 8: "Summer",
        9: "Fall", 10: "Fall", 11: "Fall",
    }
    df["season"] = df["month"].map(season_map)

    # Chuẩn hóa member_casual
    df["member_casual"] = df["member_casual"].str.lower().str.strip()
    df = df[df["member_casual"].isin(["member", "casual"])]

    # Loại bỏ trùng lặp ride_id
    if "ride_id" in df.columns:
        df = df.drop_duplicates(subset="ride_id")

    after = len(df)
    print(f"Đã loại bỏ {before - after:,} dòng ({(before - after) / before:.1%}). "
          f"Còn lại {after:,} dòng sạch.")
    return df


def main():
    df_raw = load_raw_data(RAW_DATA_PATH)
    df_clean = clean_data(df_raw)
    df_clean.to_csv(OUTPUT_PATH, index=False)
    print(f"Đã lưu dữ liệu sạch vào {OUTPUT_PATH}")


if __name__ == "__main__":
    main()
