-- 02_data_quality_checks.sql
-- Các truy vấn kiểm tra chất lượng dữ liệu sau khi làm sạch.

-- 1. Tổng số dòng
SELECT COUNT(*) AS total_rows FROM `cyclistic.trips_clean`;

-- 2. Kiểm tra giá trị null ở các cột quan trọng
SELECT
  COUNTIF(started_at IS NULL) AS null_started_at,
  COUNTIF(ended_at IS NULL) AS null_ended_at,
  COUNTIF(member_casual IS NULL) AS null_member_casual,
  COUNTIF(ride_length_min IS NULL) AS null_ride_length
FROM `cyclistic.trips_clean`;

-- 3. Phân phối giá trị member_casual (chỉ nên có 'member' và 'casual')
SELECT member_casual, COUNT(*) AS n
FROM `cyclistic.trips_clean`
GROUP BY member_casual;

-- 4. Kiểm tra ride_id trùng lặp
SELECT ride_id, COUNT(*) AS n
FROM `cyclistic.trips_clean`
GROUP BY ride_id
HAVING COUNT(*) > 1;

-- 5. Thống kê mô tả ride_length_min (min/max/avg)
SELECT
  MIN(ride_length_min) AS min_length,
  MAX(ride_length_min) AS max_length,
  AVG(ride_length_min) AS avg_length
FROM `cyclistic.trips_clean`;
