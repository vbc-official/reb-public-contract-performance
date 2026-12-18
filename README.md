# Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Kho độc lập:** `vbc-official/reb-public-contract-performance` | **Giấy phép:** MIT

Hướng dẫn thủ tục hoàn thiện hợp đồng sau trúng thầu, phát hành Bảo lãnh thực hiện hợp đồng, Bảo lãnh tiền tạm ứng và quản lý quy trình thanh toán, giải ngân vốn đầu tư công/vốn doanh nghiệp nhà nước tại Kho bạc Nhà nước.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Ngay sau khi nhà thầu nhận được Quyết định phê duyệt kết quả lựa chọn nhà thầu và Thông báo trúng thầu.
- Khi chuẩn bị hồ sơ đề nghị tạm ứng hợp đồng và giải ngân thanh toán khối lượng hoàn thành qua Kho bạc Nhà nước.
- Khi dự án được gia hạn tiến độ và cần gia hạn tương ứng các thư bảo lãnh ngân hàng để không bị chậm thanh toán.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `reb-public-contract-performance` để thực hiện: Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Đấu thầu số 22/2023/QH15 (Điều 66 về Bảo đảm thực hiện hợp đồng) và Nghị định 24/2024/NĐ-CP.
- Nghị định 99/2021/NĐ-CP quy định về quản lý, thanh toán, quyết toán dự án sử dụng vốn đầu tư công.
- Nghị định 37/2015/NĐ-CP về mức tạm ứng, thu hồi tạm ứng và thanh toán hợp đồng xây dựng.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông báo trúng thầu và dự thảo hợp đồng** | Giá trị hợp đồng, thời gian thực hiện, mức bảo đảm thực hiện hợp đồng (2%-10%) và mức tạm ứng quy định. |
| **Hạn mức bảo lãnh tại ngân hàng** | Hạn mức tín dụng bảo lãnh khả dụng của nhà thầu tại ngân hàng thương mại phát hành. |
| **Hồ sơ pháp lý dự án (đối với giải ngân vốn công)** | Quyết định phê duyệt dự án, kế hoạch vốn năm, quyết định phê duyệt kết quả lựa chọn nhà thầu và hợp đồng đã ký. |
| **Hồ sơ nghiệm thu khối lượng kỳ** | Bảng xác định giá trị khối lượng hoàn thành (Phụ lục 03a/04 Nghị định 99/2021), hóa đơn và giấy đề nghị thanh toán. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông báo trúng thầu và dự thảo hợp đồng": "<Giá trị hợp đồng, thời gian thực hiện, mức bảo đ>",
  "Hạn mức bảo lãnh tại ngân hàng": "<Hạn mức tín dụng bảo lãnh khả dụng của nhà thầu >",
  "Hồ sơ pháp lý dự án (đối với giải ngân vốn công)": "<Quyết định phê duyệt dự án, kế hoạch vốn năm, qu>",
  "Hồ sơ nghiệm thu khối lượng kỳ": "<Bảng xác định giá trị khối lượng hoàn thành (Phụ>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Hoàn thiện và ký kết hợp đồng sau trúng thầu
  - Thực hiện thương thảo/hoàn thiện hợp đồng đúng nội dung E-HSDT và E-HSMT (không thay đổi đơn giá đã trúng thầu).
  - Phát hành và nộp Bảo đảm thực hiện hợp đồng cho Chủ đầu tư trước thời điểm hợp đồng có hiệu lực (hoặc theo thời hạn quy định trong thư chấp thuận).

### Bước 2: Phát hành Bảo lãnh tiền tạm ứng và thu hồi bảo lãnh dự thầu
  - Nộp Bảo lãnh tiền tạm ứng có giá trị tương đương số tiền tạm ứng (nếu hợp đồng quy định tạm ứng > 1 tỷ đồng hoặc theo quy định hợp đồng) trước khi Chủ đầu tư chuyển tiền.
  - Yêu cầu Bên mời thầu giải tỏa/hoàn trả Bảo lãnh dự thầu ngay sau khi đã nộp Bảo lãnh thực hiện hợp đồng và ký hợp đồng.

### Bước 3: Kiểm soát hồ sơ giải ngân tại Kho bạc Nhà nước (KBNN)
  - Chuẩn bị bộ hồ sơ kiểm soát chi theo Nghị định 99/2021/NĐ-CP: Giấy đề nghị thanh toán vốn, Chứng từ chuyển tiền, Bảng xác định giá trị khối lượng hoàn thành theo hợp đồng.
  - Theo dõi tiến độ giải ngân kế hoạch vốn năm (đặc biệt lưu ý thời hạn giải ngân trước 31/01 năm sau để tránh bị hủy dự toán).

### Bước 4: Theo dõi thu hồi tạm ứng và giảm dần giá trị bảo lãnh
  - Đảm bảo tỷ lệ thu hồi tạm ứng qua từng đợt thanh toán đúng công thức hợp đồng để thu hồi hết 100% tạm ứng khi giá trị thanh toán đạt mốc quy định (thường là 80% giá trị hợp đồng).
  - Làm văn bản đề nghị giảm giá trị Bảo lãnh tiền tạm ứng tương ứng với phần tạm ứng đã thu hồi.

### Bước 5: Gia hạn bảo lãnh kịp thời và giải tỏa khi hoàn thành hợp đồng
  - Thiết lập cảnh báo trước 30 ngày khi Bảo lãnh thực hiện hợp đồng hoặc Bảo lãnh tạm ứng sắp hết hạn; nếu hợp đồng chưa xong phải gia hạn ngay.
  - Chuyển tiếp sang Bảo lãnh bảo hành (thường 3%-5%) để giải tỏa Bảo lãnh thực hiện hợp đồng sau khi ký Biên bản nghiệm thu bàn giao.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Mức Bảo đảm thực hiện hợp đồng (Luật Đấu thầu 2023): Từ 2% đến 10% giá hợp đồng tùy theo quy mô và tính chất gói thầu.
- Thu hồi tiền tạm ứng (Nghị định 37/2015 & 99/2021): Tiền tạm ứng phải được thu hồi dần qua các lần thanh toán khối lượng hoàn thành và thu hồi hết khi tổng giá trị thanh toán đạt 80% giá trị hợp đồng.
- Hiệu lực của Bảo đảm thực hiện hợp đồng phải kéo dài cho đến khi công trình được nghiệm thu bàn giao và chuyển sang nghĩa vụ bảo hành (nếu có).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chậm nộp Bảo lãnh thực hiện hợp đồng quá thời hạn quy định dẫn đến bị tịch thu Bảo đảm dự thầu và hủy kết quả trúng thầu.
- [!] Quên gia hạn Bảo lãnh thực hiện hợp đồng khi công trình kéo dài tiến độ, khiến Kho bạc hoặc Chủ đầu tư tạm dừng giải ngân các đợt thanh toán.
- [!] Dồn hồ sơ thanh toán khối lượng vào cuối tháng 12 gây quá tải tại Kho bạc Nhà nước và lỡ hạn giải ngân kế hoạch vốn năm.

### Checklist đầu ra bắt buộc
- [ ] Bảng theo dõi hiệu lực các loại Bảo lãnh (Dự thầu, Thực hiện HĐ, Tạm ứng, Bảo hành).
- [ ] Checklist hồ sơ kiểm soát chi và giải ngân tại Kho bạc Nhà nước theo Nghị định 99/2021/NĐ-CP.
- [ ] Bảng tính theo dõi lũy kế giải ngân và thu hồi tiền tạm ứng qua từng đợt IPC.
- [ ] Mẫu Công văn đề nghị giảm giá trị bảo lãnh tạm ứng và hoàn trả bảo lãnh thực hiện hợp đồng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/reb-public-contract-performance.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\reb-public-contract-performance` (Windows) hoặc `~/.gemini/config/plugins/reb-public-contract-performance` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/reb-public-contract-performance/` vào `.agents/skills/reb-public-contract-performance` hoặc `.claude/skills/reb-public-contract-performance`.

### Cấu trúc tệp trong Repository
```text
reb-public-contract-performance/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/reb-public-contract-performance/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
