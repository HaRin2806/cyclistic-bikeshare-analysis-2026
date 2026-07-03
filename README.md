# Cyclistic Bike-Share Analysis

**Case Study 1: How Does a Bike-Share Navigate Speedy Success?**
*Google Data Analytics Professional Certificate — Capstone Project*

![Status](https://img.shields.io/badge/status-in%20progress-yellow)
![Tools](https://img.shields.io/badge/tools-SQL%20%7C%20R%20%7C%20Tableau-blue)

---

## Giới thiệu

Cyclistic là một công ty bike-share (xe đạp chia sẻ) giả định tại Chicago, sở hữu hơn 5.800 xe đạp và 692 trạm đỗ trên toàn thành phố. Cyclistic phục vụ hai nhóm khách hàng chính:

- **Casual riders**: khách mua vé lẻ (single-ride) hoặc vé ngày (full-day pass)
- **Members**: khách mua gói thành viên năm (annual membership)

Giám đốc Marketing **Lily Moreno** tin rằng tương lai tăng trưởng của công ty phụ thuộc vào việc tối đa hóa số lượng thành viên năm. Nhiệm vụ của nhóm phân tích là tìm hiểu **casual riders và annual members sử dụng xe đạp Cyclistic khác nhau như thế nào**, từ đó đề xuất chiến lược marketing chuyển đổi casual riders thành members.

## Câu hỏi kinh doanh (Business Task)

> How do annual members and casual riders use Cyclistic bikes differently?

## Quy trình phân tích

Dự án được thực hiện theo 6 bước của quy trình phân tích dữ liệu:

| Bước | Nội dung | Tài liệu liên quan |
|------|----------|---------------------|
| **1. Ask** | Xác định bài toán kinh doanh, stakeholders | [`docs/01_ask.md`](docs/01_ask.md) |
| **2. Prepare** | Thu thập, đánh giá độ tin cậy dữ liệu (ROCCC) | [`docs/02_prepare.md`](docs/02_prepare.md) |
| **3. Process** | Làm sạch, chuẩn hóa dữ liệu | [`scripts/`](scripts/), [`sql/`](sql/) |
| **4. Analyze** | Phân tích xu hướng, tổng hợp thống kê | [`notebooks/`](notebooks/) |
| **5. Share** | Trực quan hóa dữ liệu | [`visuals/`](visuals/) |
| **6. Act** | Đề xuất khuyến nghị | [`reports/final_report.md`](reports/final_report.md) |

## Cấu trúc thư mục

```
cyclistic-bikeshare-analysis/
├── data/
│   ├── raw/            # Dữ liệu gốc (không đưa lên GitHub — xem .gitignore)
│   └── processed/      # Dữ liệu đã làm sạch, sẵn sàng phân tích
├── scripts/             # Script Python xử lý & làm sạch dữ liệu
├── sql/                  # Truy vấn SQL dùng để tổng hợp, kiểm tra dữ liệu
├── notebooks/           # Jupyter notebooks cho phân tích khám phá
├── reports/              # Báo cáo cuối cùng (markdown/PDF)
├── visuals/              # Biểu đồ, dashboard xuất ra (PNG, Tableau links...)
├── docs/                 # Tài liệu chi tiết từng bước Ask–Prepare–Process...
├── .gitignore
├── LICENSE
└── README.md
```

## Nguồn dữ liệu

Dữ liệu chuyến đi lịch sử 12 tháng gần nhất của Cyclistic (dữ liệu công khai do Motivate International Inc. cung cấp theo [giấy phép này](https://divvybikes.com/data-license-agreement)). Do vấn đề bảo mật, dữ liệu **không chứa thông tin cá nhân (PII)** của người dùng.

##  Công cụ sử dụng

- **SQL** (BigQuery / PostgreSQL) — tổng hợp và truy vấn dữ liệu lớn
- **R / Python** — làm sạch, chuyển đổi dữ liệu
- **Tableau / Excel** — trực quan hóa dữ liệu

## Kết quả chính (sẽ cập nhật sau khi hoàn thành phân tích)

- [ ] So sánh thời lượng chuyến đi trung bình giữa 2 nhóm khách hàng
- [ ] So sánh tần suất sử dụng theo ngày trong tuần / theo mùa
- [ ] Xác định các trạm/khu vực phổ biến của từng nhóm
- [ ] 3 khuyến nghị marketing hàng đầu

## Tác giả

Dự án được thực hiện như một phần của **Google Data Analytics Professional Certificate**.

## Giấy phép

Dữ liệu sử dụng theo giấy phép của Motivate International Inc. Mã nguồn trong repo này được phát hành theo giấy phép [MIT](LICENSE).
