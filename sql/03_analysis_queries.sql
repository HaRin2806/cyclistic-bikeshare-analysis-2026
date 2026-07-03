-- 03_analysis_queries.sql
-- Các truy vấn phục vụ bước Analyze: so sánh member vs casual.

-- 1. Thời lượng chuyến đi trung bình theo loại khách hàng
SELECT
  member_casual,
  ROUND(AVG(ride_length_min), 1) AS avg_ride_length_min,
  ROUND(APPROX_QUANTILES(ride_length_min, 2)[OFFSET(1)], 1) AS median_ride_length_min
FROM `cyclistic.trips_clean`
GROUP BY member_casual;

-- 2. Số chuyến đi & thời lượng trung bình theo ngày trong tuần
SELECT
  member_casual,
  day_of_week,
  COUNT(*) AS num_rides,
  ROUND(AVG(ride_length_min), 1) AS avg_ride_length_min
FROM `cyclistic.trips_clean`
GROUP BY member_casual, day_of_week
ORDER BY member_casual, day_of_week;

-- 3. Số chuyến đi theo tháng/mùa
SELECT
  member_casual,
  season,
  month,
  COUNT(*) AS num_rides
FROM `cyclistic.trips_clean`
GROUP BY member_casual, season, month
ORDER BY member_casual, month;

-- 4. Top 10 trạm khởi hành phổ biến nhất theo từng nhóm khách hàng
SELECT
  member_casual,
  start_station_name,
  COUNT(*) AS num_rides
FROM `cyclistic.trips_clean`
WHERE start_station_name IS NOT NULL
GROUP BY member_casual, start_station_name
QUALIFY ROW_NUMBER() OVER (PARTITION BY member_casual ORDER BY COUNT(*) DESC) <= 10
ORDER BY member_casual, num_rides DESC;

-- 5. Loại xe (rideable_type) ưa thích theo nhóm khách hàng
SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS num_rides
FROM `cyclistic.trips_clean`
GROUP BY member_casual, rideable_type
ORDER BY member_casual, num_rides DESC;
