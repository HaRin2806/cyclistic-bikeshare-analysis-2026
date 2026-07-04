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
| ![Duration by Season](../visuals/visuals/duration_by_season.png) | ... |
| ![Top Station](../visuals/visuals/top_station.png) | ... |
| ![Cyclistic Bike-Share Analysis](../visuals/visuals/cyclistic_bikeshare_analysis.png) | ... |

**Kết luận cuối cùng dựa trên phân tích**
Thành viên và khách vãng lai sử dụng Cyclistic cho hai mục đích khác biệt rõ ràng: member dùng để đi lại/đi làm (chuyến ngắn ~12,1 phút, đều đặn các ngày trong tuàn, tập trung quanh khu trung tâm kinh doanh), còn casual dùng để giải trí/ du lịch (chuyến dài ~18,9 phút, tập trung cuối tuần và mùa hè, tại các điểm du lịch như Navy Pier, Millenium Park). Đây là sự khác biệt về hành vi và động cơ sử dụng, không chỉ là khác biệt về giá.

**Nhóm và doanh nghiệp có thể áp dụng những hiểu biết này**
Nhóm marketing có thể nhắm chiến dịch đúng vào động cơ giải trí của casual thay vì cố thuyết phục họ mua thẻ theo logic "đi làm tiết kiệm hơn" (logic này không đúng với casual). Nên tập trung thông điệp: thẻ thành viên giúp họ tiết kiệm khi đi chơi thường xuyên vào cuối tuần/ mùa hè, và quảng cáo tại đúng các trạm/ điểm du lịch mà casual hay dùng.

**Các bước tiếp theo mà các bên liên quan sẽ thực hiện**
- Nhóm marketing (Moreno) thiết kế chiến dịch cụ thể theo 3 đề xuất dưới đây.
- Trình bày dashboard Tableau cho ban điều hành để xin phê duyệt ngân sách.
- Sau khi triển khai, cần đo lại tỷ lệ chuyển đổi casual -> member để đánh giá hiệu quả.

**Các dữ liệu bổ sung có thể mở rộng phát hiện**
- Dữ liệu khảo sát/ phản hồ khách hàng (lý do không mua thẻ) - trả lời caaaau hỏi 2 mà Moreno đặt ra.
- Dữ liệu về chi phí/ giá vé để tính ROI của từng đề xuất.
- Dữ liệu về hiệu quả các kênh digital media hiện tại - phục vụ câu hỏi 3.

## 6. Ba khuyến nghị hàng đầu

1. **Ra mắt "Gói thành viên cuối tuần"**
* Vì casual tập trung mạnh vào thứ Bảy (431.737 chuyến) và Chủ Nhật (359.373 chuyến) với thời lượng dài hơn, đề xuất một hạng thẻ thành viên giá thấp hơn, chỉ áp dụng ưu đãi vào cuối tuần - giảm rào cản giá cho nhóm chỉ đi chơi cuối tuần mà không cần trả phí thành viên full-time.

2. **Quảng cáo tại chính các trạm casual hay dùng, theo mùa cao điểm**
* Đặt bảng hiệu/quảng cáo số ngay tại Navy Pier, Millenium Park, Michigan Ave & Oak St - đúng lúc mùa hè (khi casual đi xe trung bình 20,78 phút, cao nhất trong năm) với thông điệp nhấn vào lợi ích tài chính khi trở thành thành viên nếu họ đi chơi thường xuyên.

3. **Chương trình "Dùng thử thẻ thành viên" theo mùa**
* Cho phép casual thử trải nghiệm quyền lợi thành viên trong 1 mùa (ví dụ chỉ mùa hè - thời điểm casual hoạt động mạnh nhất) với giá ưu đãi, giúp họ trải nghiệm giá trị thực tế trước khi quyết định mua thẻ hàng năm đầy đủ.

---
*Báo cáo này là một phần của Google Data Analytics Professional Certificate Capstone Project.*
