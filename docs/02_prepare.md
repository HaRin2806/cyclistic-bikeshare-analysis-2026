# 2. Prepare — Chuẩn bị dữ liệu

## Nguồn dữ liệu

- Dữ liệu chuyến đi lịch sử 12 tháng gần nhất do **Motivate International Inc.** cung cấp (dữ liệu Divvy thực tế, được đổi tên thành "Cyclistic" cho mục đích case study).
- Định dạng: file `.csv`, mỗi tháng một file.
- Tải dữ liệu tại: [Divvy Trip Data](https://divvy-tripdata.s3.amazonaws.com/index.html)
- Giấy phép sử dụng: [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement)

## Cấu trúc dữ liệu

Mỗi bản ghi (row) là một chuyến đi, với các cột chính:

| Cột | Mô tả |
|---|---|
| `ride_id` | Mã định danh chuyến đi |
| `rideable_type` | Loại xe (classic, electric, docked...) |
| `started_at` / `ended_at` | Thời điểm bắt đầu/kết thúc |
| `start_station_name` / `end_station_name` | Trạm đi/trạm đến |
| `start_lat`, `start_lng`, `end_lat`, `end_lng` | Tọa độ |
| `member_casual` | Loại khách hàng: `member` hoặc `casual` |

## Đánh giá độ tin cậy dữ liệu (ROCCC)

| Tiêu chí | Đánh giá |
|---|---|
| **Reliable** (Đáng tin cậy) | Dữ liệu thực tế từ hệ thống Divvy, không có sai số thu thập rõ ràng |
| **Original** (Gốc) | Dữ liệu gốc từ nhà cung cấp dịch vụ, không qua trung gian |
| **Comprehensive** (Toàn diện) | Bao phủ đầy đủ 12 tháng, đủ trường thông tin cần thiết |
| **Current** (Cập nhật) | Dữ liệu 12 tháng gần nhất |
| **Cited** (Có nguồn trích dẫn) | Có giấy phép và nguồn công khai rõ ràng |

## Vấn đề về quyền riêng tư

Dữ liệu **không chứa thông tin cá nhân (PII)** — không thể liên kết chuyến đi với thẻ tín dụng hay danh tính người dùng cụ thể. Điều này giới hạn khả năng phân tích ở mức hành vi tổng hợp (aggregate), không thể phân tích theo cá nhân.

## Hạn chế của dữ liệu

- Không có thông tin nhân khẩu học (tuổi, giới tính, thu nhập...)
- Không biết liệu một casual rider có mua nhiều vé lẻ hay không (do không có ID cá nhân)
- Có thể có dữ liệu thiếu/lỗi (trạm null, thời gian âm...) cần xử lý ở bước Process

## Deliverable của bước này

Phân tích sử dụng dữ liệu chuyến đi công khai của hệ thống bike-share Chicago (Divvy), do Motivate International Inc. cung cấp theo giấy phép sử dụng công khai, bao gồm 12 file .csv tương ứng với 12 tháng gần nhất. Dữ liệu ở cấp độ từng chuyến đi, đạt chuẩn ROCCC, không chứa thông tin định danh cá nhân, và được hợp nhất thành một bộ dữ liệu duy nhất để phục vụ phân tích so sánh giữa thành viên hagf năm và khách vãng lai.
