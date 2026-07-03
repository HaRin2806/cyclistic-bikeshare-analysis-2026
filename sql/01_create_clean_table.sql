-- 01_create_clean_table.sql
-- Tạo bảng dữ liệu sạch từ bảng chuyến đi thô, sẵn sàng cho bước Analyze.
-- Cú pháp tương thích BigQuery Standard SQL (điều chỉnh nhẹ nếu dùng PostgreSQL).

CREATE OR REPLACE TABLE `cyclistic.trips_clean` AS
SELECT
  ride_id,
  rideable_type,
  started_at,
  ended_at,
  start_station_name,
  end_station_name,
  member_casual,

  -- Thời lượng chuyến đi (phút)
  TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS ride_length_min,

  -- Thứ trong tuần (1 = Chủ nhật ... 7 = Thứ bảy)
  EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week,

  -- Tháng và mùa
  EXTRACT(MONTH FROM started_at) AS month,
  CASE
    WHEN EXTRACT(MONTH FROM started_at) IN (12, 1, 2) THEN 'Winter'
    WHEN EXTRACT(MONTH FROM started_at) IN (3, 4, 5) THEN 'Spring'
    WHEN EXTRACT(MONTH FROM started_at) IN (6, 7, 8) THEN 'Summer'
    ELSE 'Fall'
  END AS season

FROM `cyclistic.trips_raw`
WHERE
  started_at IS NOT NULL
  AND ended_at IS NOT NULL
  AND member_casual IN ('member', 'casual')
  AND TIMESTAMP_DIFF(ended_at, started_at, MINUTE) > 0
  AND TIMESTAMP_DIFF(ended_at, started_at, MINUTE) <= 1440;
