# 3. Process — Làm sạch & chuẩn hóa dữ liệu

## Công cụ sử dụng

| Công cụ | Lý do chọn |
|---|---|
| **SQL (BigQuery)** | Xử lý hiệu quả tập dữ liệu lớn (hàng triệu dòng/năm) |
| **R hoặc Python (pandas)** | Làm sạch, biến đổi dữ liệu, tính toán cột mới |
| **Excel/Google Sheets** | Kiểm tra nhanh mẫu dữ liệu nhỏ, tạo pivot table sơ bộ |

## Các bước làm sạch dữ liệu

1. **Gộp dữ liệu 12 tháng** thành một bảng/dataframe duy nhất, đảm bảo tên cột nhất quán giữa các file.
2. **Kiểm tra và xử lý giá trị thiếu (null)**: loại bỏ hoặc đánh dấu các dòng thiếu `start_station_name`, `end_station_name`, `started_at`, `ended_at`.
3. **Tạo cột `ride_length`**: `ended_at - started_at` (đơn vị phút).
4. **Tạo cột `day_of_week`**: trích xuất thứ trong tuần từ `started_at` (1 = Chủ nhật, 7 = Thứ bảy).
5. **Tạo cột `month`** và **`season`**: phục vụ phân tích theo mùa.
6. **Loại bỏ outliers/lỗi dữ liệu**:
   - `ride_length <= 0` (thời gian âm hoặc bằng 0)
   - `ride_length` bất thường lớn (ví dụ > 24 giờ, có thể do xe bị giữ để bảo trì)
   - Các chuyến đi test nội bộ từ trạm bảo trì (nếu có cờ đánh dấu)
7. **Chuẩn hóa giá trị `member_casual`**: đảm bảo chỉ có 2 giá trị `member` / `casual`, không có biến thể chính tả khác.
8. **Kiểm tra trùng lặp `ride_id`**: loại bỏ bản ghi trùng.

## Script & Query

- [`scripts/clean_data.py`](../scripts/) — script Python làm sạch & gộp dữ liệu
- [`sql/01_create_clean_table.sql`](../sql/) — tạo bảng dữ liệu sạch trong BigQuery/PostgreSQL
- [`sql/02_data_quality_checks.sql`](../sql/) — các câu query kiểm tra chất lượng dữ liệu

## Ghi chú kiểm tra chất lượng

Sau khi làm sạch, xác minh:
- Tổng số dòng trước/sau khi loại bỏ outliers (ghi log % dữ liệu bị loại)
- Không còn giá trị null ở các cột bắt buộc
- Phân phối `ride_length` hợp lý (không còn giá trị âm/cực đoan)
- Đã đọc 12 file, tổng 5,848,703 dòng.
- Đã loại bỏ 5,900 dòng (0.1%). Còn lại 5,842,803 dòng sạch.
## Deliverable của bước này

 Tài liệu hóa toàn bộ quá trình làm sạch/biến đổi dữ liệu — như trên, kèm script/query đi kèm.
