# Báo cáo cuối cùng: Cyclistic Bike-Share Analysis

## 1. Phát biểu bài toán kinh doanh
*(Xem chi tiết tại [docs/01_ask.md](../docs/01_ask.md))*

> How do annual members and casual riders use Cyclistic bikes differently?

## 2. Mô tả nguồn dữ liệu
*(Xem chi tiết tại [docs/02_prepare.md](../docs/02_prepare.md))*

## 3. Quá trình làm sạch dữ liệu
*(Xem chi tiết tại [docs/03_process.md](../docs/03_process.md))*

## 4. Tóm tắt phân tích

Dựa trên 5.842.803 chuyến đi trong 12 tháng (3.747.264 của thành viên, 2.095.439 của khách vãng lai), ba phát hiện chính nổi bật:
- Khách vãng lai đi xe lâu hơn đáng kể. Thời lượng trung bình của casual là 18,87 phút, so với 12,006 phút của member - gấp gần 1,6 lần. Khoảng cách này càng rõ vào cuối tuần: CHủ nhật casual trung bình 21,86 phút so với member chỉ 13,23 phút.
- Hai nhóm có nhịp sử dụng trong tuần ngược nhau. Mêber đi xe nhiều nhất vào các ngày trong tuần (thứ Ba - thứ Năm, quanh 592.000 - 601.000 chuyến/ngày) phản ánh mục đích đi làm/đi học. Ngược lại, casual đi xe nhiều nhất vào thứ Bảy (431,737 chuyến) và Chủ Nhật (359.373 chuyến) cho thấy mục đích giải trí, du lịch cuối tuần.
- Casual biên động mạnh theo mùa, member khá ổn định. Thời lượng trung bình của casual dao động từ 13.10 phút (Đông) đến 20,78 phút (Hè) - chênh nhau gần 1,6 lần giữa mùa thấp và cao điểm. Trong khi đó, member chỉ dao động nhẹ từ 11,02 đến 12,78 phút quanh năm, cho thấy nhu cầu sử dụng ổn định, ít phụ thuộc thời tiết/thời vụ.
- Trạm phổ biến của hai nhóm năm ở khu vực khác nhau. Top trạm của member tập trung ở khu vực trung tâm kinh doanh (Canal St & Madison St, CLinton St & Washington BLVD...) - phù hợp với mục đích đi làm. Top trạm của casual là các điểm du lịch/ giải trí nổi bật (Navy Pier - 38.937 chuyến, DuSable Lake Shore DR & Monroe St, Millenium Park, Shedd Aquarium...) - càng khẳng định mục đích sử dụng để tham quan/vui chơi.

**Kết luận:** Member sử dụng Cyclistic như một phương tiện đi lại thường xuyên, ổn định quanh năm cho mục đích công việc; casual sử dụng chủ yếu để giải trí, tập trung vào cuối tuần, mùa hè, và các điểm du lịch - đây là cơ sở quan trọng để thiết kế chiến dịch marketing chuyển đổi ở bước tiếp theo.

## 5. Trực quan hóa & phát hiện chính

| Biểu đồ | Phát hiện chính |
|---|---|
| ![Weekly pattern](../visuals/rides_by_day_of_week.png) | ... |
| ![Weekly pattern](../visuals/visuals/duration_by_season.png) | ... |
| ![Weekly pattern](../visuals/visuals/top_station.png) | ... |
| ![Cyclistic Bike-Share Analysis](../visuals/visuals/cyclistic_bikeshare_analysis.png) | ... |

## 6. Ba khuyến nghị hàng đầu

1. **Khuyến nghị 1** — ...
2. **Khuyến nghị 2** — ...
3. **Khuyến nghị 3** — ...

---
*Báo cáo này là một phần của Google Data Analytics Professional Certificate Capstone Project.*
