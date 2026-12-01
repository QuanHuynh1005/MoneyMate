# MONEY MATE – PHÂN TÍCH CÁC BÊN LIÊN QUAN (STAKEHOLDER ANALYSIS)

**Tên dự án:** MoneyMate – Ứng dụng quản lý tài chính cá nhân  
**Loại tài liệu:** Stakeholder Analysis  
**Phiên bản:** 1.0  
**Trạng thái:** Draft  
**Người thực hiện:** Business Analyst – Portfolio Project

---

## 1. Mục đích tài liệu (Document Purpose)

Tài liệu Stakeholder Analysis được xây dựng nhằm xác định và phân tích các bên liên quan đến dự án MoneyMate.

Thông qua tài liệu này, Business Analyst có thể hiểu được vai trò, trách nhiệm, nhu cầu, mức độ ảnh hưởng và mức độ quan tâm của từng bên liên quan.

Kết quả phân tích là cơ sở để xác định phương pháp trao đổi thông tin, quản lý kỳ vọng và hỗ trợ quá trình phát triển sản phẩm.

## 2. Tổng quan các bên liên quan (Stakeholder Overview)

Các bên liên quan của MoneyMate được xác định dựa trên mô hình dự án phát triển ứng dụng quản lý tài chính cá nhân.

| Mã | Stakeholder | Vai trò | Phân loại |
|---|---|---|---|
| ST-01 | Project Owner | Định hướng và đưa ra quyết định về sản phẩm. | Nội bộ dự án |
| ST-02 | Business Analyst | Thu thập, phân tích và tài liệu hóa yêu cầu nghiệp vụ. | Nội bộ dự án |
| ST-03 | Developer | Phát triển và triển khai các chức năng của ứng dụng. | Nội bộ dự án |
| ST-04 | Tester | Kiểm thử chức năng và đánh giá chất lượng sản phẩm. | Nội bộ dự án |
| ST-05 | End User | Sử dụng ứng dụng để quản lý tài chính cá nhân. | Bên sử dụng sản phẩm |

**Lưu ý:** MoneyMate là dự án portfolio cá nhân. Các vai trò Project Owner, Business Analyst, Developer và Tester được sử dụng để mô phỏng cơ cấu trách nhiệm trong một dự án phần mềm thực tế, không khẳng định đã có một đội ngũ riêng biệt tham gia.

## 3. Phân tích chi tiết Stakeholder (Stakeholder Analysis)

### 3.1. Project Owner

**Mã:** ST-01

**Vai trò:**
- Xác định định hướng phát triển sản phẩm.
- Xác định mục tiêu và phạm vi dự án.
- Đưa ra quyết định về thứ tự ưu tiên chức năng.
- Đánh giá kết quả phát triển sản phẩm.

**Mối quan tâm:**
- Sản phẩm giải quyết đúng vấn đề của người dùng.
- Các chức năng phù hợp với mục tiêu dự án.
- Phạm vi phát triển được kiểm soát.
- Sản phẩm có thể tiếp tục mở rộng trong tương lai.

**Mức độ ảnh hưởng:** Cao

**Mức độ quan tâm:** Cao

### 3.2. Business Analyst

**Mã:** ST-02

**Vai trò:**
- Phân tích vấn đề nghiệp vụ.
- Xác định nhu cầu của người dùng.
- Thu thập và phân tích yêu cầu.
- Xây dựng tài liệu BRD, FRD và User Stories.
- Mô hình hóa quy trình nghiệp vụ.
- Làm rõ yêu cầu với các bên liên quan.
- Theo dõi sự liên kết giữa yêu cầu và chức năng.

**Mối quan tâm:**
- Yêu cầu được mô tả rõ ràng và đầy đủ.
- Các yêu cầu không mâu thuẫn với nhau.
- Phạm vi nghiệp vụ được xác định chính xác.
- Yêu cầu có thể được kiểm thử và nghiệm thu.

**Mức độ ảnh hưởng:** Cao

**Mức độ quan tâm:** Cao

### 3.3. Developer

**Mã:** ST-03

**Vai trò:**
- Phân tích tính khả thi về mặt kỹ thuật.
- Thiết kế và phát triển chức năng.
- Tích hợp Firebase Authentication và Cloud Firestore.
- Xử lý dữ liệu và logic nghiệp vụ.
- Sửa lỗi phát sinh trong quá trình phát triển.

**Mối quan tâm:**
- Yêu cầu có tính rõ ràng và khả thi.
- Luồng xử lý được mô tả đầy đủ.
- Dữ liệu đầu vào và đầu ra được xác định.
- Hạn chế thay đổi yêu cầu không cần thiết trong quá trình phát triển.

**Mức độ ảnh hưởng:** Cao

**Mức độ quan tâm:** Cao

### 3.4. Tester

**Mã:** ST-04

**Vai trò:**
- Phân tích yêu cầu để xây dựng Test Scenarios.
- Thiết kế Test Cases.
- Thực hiện kiểm thử chức năng.
- Ghi nhận và báo cáo lỗi.
- Kiểm thử hồi quy sau khi sửa lỗi.
- Đánh giá mức độ đáp ứng yêu cầu của hệ thống.

**Mối quan tâm:**
- Yêu cầu có thể kiểm thử được.
- Acceptance Criteria rõ ràng.
- Các trường hợp ngoại lệ được xác định.
- Kết quả thực tế đáp ứng kết quả mong đợi.

**Mức độ ảnh hưởng:** Trung bình

**Mức độ quan tâm:** Cao

### 3.5. End User

**Mã:** ST-05

**Vai trò:**
- Đăng ký và sử dụng ứng dụng.
- Ghi nhận các khoản thu nhập và chi tiêu.
- Quản lý ví tiền và ngân sách.
- Theo dõi số liệu thống kê tài chính.
- Cung cấp phản hồi về trải nghiệm sử dụng.

**Mối quan tâm:**
- Giao diện dễ sử dụng.
- Thao tác ghi nhận giao dịch nhanh chóng.
- Dữ liệu tài chính được lưu trữ chính xác.
- Thông tin cá nhân và dữ liệu tài chính được bảo vệ.
- Số liệu thống kê dễ hiểu và hữu ích.

**Mức độ ảnh hưởng:** Trung bình

**Mức độ quan tâm:** Cao

---

## 4. Ma trận quyền lực và mức độ quan tâm (Power – Interest Matrix)

Ma trận Power – Interest được sử dụng để phân loại stakeholder dựa trên hai yếu tố:

- **Power:** Mức độ quyền lực hoặc khả năng ảnh hưởng đến quyết định dự án.
- **Interest:** Mức độ quan tâm đến kết quả và tiến độ dự án.

| Nhóm | Stakeholder | Chiến lược quản lý |
|---|---|---|
| Power cao – Interest cao | Project Owner, Business Analyst | Quản lý chặt chẽ, thường xuyên trao đổi. |
| Power cao – Interest thấp | Không xác định trong mô hình hiện tại | Duy trì sự hài lòng khi phát sinh. |
| Power thấp – Interest cao | Developer, Tester, End User | Cung cấp thông tin đầy đủ và thường xuyên tiếp nhận phản hồi. |
| Power thấp – Interest thấp | Không xác định trong mô hình hiện tại | Theo dõi khi cần thiết. |

**Lưu ý:** Việc phân loại trên là đánh giá sơ bộ phục vụ portfolio. Mức độ ảnh hưởng thực tế có thể thay đổi tùy theo cơ cấu tổ chức và bối cảnh dự án.

## 5. Kế hoạch giao tiếp với Stakeholder (Stakeholder Communication Plan)

| Stakeholder | Nội dung trao đổi | Phương thức | Tần suất đề xuất |
|---|---|---|---|
| Project Owner | Mục tiêu, phạm vi, ưu tiên và tiến độ dự án. | Họp, báo cáo tiến độ. | Khi có mốc quan trọng. |
| Business Analyst | Yêu cầu nghiệp vụ, tài liệu và thay đổi yêu cầu. | Tài liệu, trao đổi trực tiếp. | Xuyên suốt dự án. |
| Developer | Yêu cầu chức năng, luồng xử lý và vấn đề kỹ thuật. | Họp, tài liệu, trao đổi nhóm. | Trong quá trình phát triển. |
| Tester | Yêu cầu, Acceptance Criteria và lỗi hệ thống. | Test Case, Bug Report. | Trong quá trình kiểm thử. |
| End User | Nhu cầu, phản hồi và trải nghiệm sử dụng. | Phỏng vấn, khảo sát, phản hồi. | Khi thu thập và đánh giá nhu cầu. |

## 6. Nhu cầu và kỳ vọng của Stakeholder (Stakeholder Needs & Expectations)

| Stakeholder | Nhu cầu chính | Kỳ vọng |
|---|---|---|
| Project Owner | Sản phẩm đáp ứng mục tiêu dự án. | Sản phẩm hoàn thành đúng phạm vi. |
| Business Analyst | Thông tin nghiệp vụ rõ ràng. | Yêu cầu đầy đủ, nhất quán và có thể truy vết. |
| Developer | Yêu cầu có thể triển khai. | Hạn chế yêu cầu mơ hồ và thay đổi đột ngột. |
| Tester | Tiêu chí kiểm thử rõ ràng. | Có thể xác định chính xác kết quả Pass/Fail. |
| End User | Ứng dụng dễ sử dụng và hữu ích. | Quản lý tài chính thuận tiện, dữ liệu chính xác. |

## 7. Kết luận (Conclusion)

Việc xác định và phân tích stakeholder giúp dự án MoneyMate làm rõ vai trò, trách nhiệm và kỳ vọng của các bên liên quan.

Thông qua Stakeholder Analysis, Business Analyst có cơ sở để lựa chọn phương pháp giao tiếp phù hợp, quản lý kỳ vọng và đảm bảo các yêu cầu nghiệp vụ được xem xét từ nhiều góc độ.

Đây là cơ sở quan trọng cho các bước tiếp theo như xây dựng Business Requirements Document (BRD), Functional Requirements Document (FRD) và User Stories.
