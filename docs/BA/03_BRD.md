# MONEY MATE – TÀI LIỆU YÊU CẦU NGHIỆP VỤ (BUSINESS REQUIREMENTS DOCUMENT)

**Tên dự án:** MoneyMate – Ứng dụng quản lý tài chính cá nhân  
**Tên tài liệu:** Business Requirements Document (BRD)  
**Mã tài liệu:** MM-BA-BRD-001  
**Phiên bản:** 1.0  
**Trạng thái:** Draft  
**Người thực hiện:** Business Analyst – Portfolio Project

---

## 1. Mục đích tài liệu (Document Purpose)

Tài liệu Business Requirements Document (BRD) được xây dựng nhằm xác định và mô tả các yêu cầu nghiệp vụ của ứng dụng MoneyMate.

Tài liệu giúp làm rõ những vấn đề mà người dùng đang gặp phải, nhu cầu cần giải quyết, mục tiêu nghiệp vụ và các yêu cầu mà hệ thống cần đáp ứng.

BRD đóng vai trò là cơ sở để phát triển các tài liệu chi tiết hơn như Functional Requirements Document (FRD), User Stories, Use Case và Acceptance Criteria.

## 2. Tổng quan nghiệp vụ (Business Overview)

### 2.1. Bối cảnh nghiệp vụ

Người dùng cần quản lý nhiều hoạt động tài chính cá nhân như nhận thu nhập, chi tiêu, theo dõi số dư và kiểm soát ngân sách.

Khi sử dụng các phương pháp ghi chép thủ công hoặc nhiều công cụ riêng biệt, người dùng có thể gặp khó khăn trong việc tổng hợp dữ liệu và đánh giá tình hình tài chính.

MoneyMate được xây dựng nhằm cung cấp một nền tảng tập trung để hỗ trợ người dùng quản lý các hoạt động tài chính cá nhân.

### 2.2. Vấn đề nghiệp vụ

| Mã | Vấn đề | Ảnh hưởng |
|---|---|---|
| PB-01 | Người dùng khó quản lý các giao dịch thu nhập và chi tiêu tập trung. | Dữ liệu tài chính dễ bị phân tán. |
| PB-02 | Người dùng thiếu thông tin tổng quan về tình hình thu chi. | Khó đánh giá tình hình tài chính. |
| PB-03 | Các khoản chi tiêu chưa được phân loại rõ ràng. | Khó xác định nhóm chi tiêu chính. |
| PB-04 | Người dùng gặp khó khăn khi theo dõi ngân sách. | Có nguy cơ chi tiêu vượt kế hoạch. |
| PB-05 | Người dùng cần nhiều thao tác để xem lại lịch sử giao dịch. | Tốn thời gian tra cứu thông tin. |

## 3. Mục tiêu nghiệp vụ (Business Goals)

| Mã | Mục tiêu | Kết quả mong đợi |
|---|---|---|
| BG-01 | Tập trung hóa dữ liệu tài chính cá nhân. | Người dùng quản lý thông tin tài chính trên một ứng dụng. |
| BG-02 | Đơn giản hóa việc ghi nhận giao dịch. | Người dùng có thể ghi nhận các khoản thu và chi. |
| BG-03 | Cải thiện khả năng theo dõi tài chính. | Người dùng xem được thông tin tổng quan về thu chi. |
| BG-04 | Hỗ trợ quản lý nhiều ví tiền. | Người dùng theo dõi được các nguồn tiền riêng biệt. |
| BG-05 | Hỗ trợ kiểm soát ngân sách. | Người dùng thiết lập và theo dõi ngân sách. |
| BG-06 | Hỗ trợ phân tích thói quen chi tiêu. | Người dùng xem được số liệu thống kê tài chính. |

## 4. Phạm vi nghiệp vụ (Business Scope)

### 4.1. Trong phạm vi (In Scope)

Dự án tập trung vào các nghiệp vụ:

1. Quản lý tài khoản người dùng.
2. Quản lý giao dịch thu nhập và chi tiêu.
3. Quản lý ví tiền.
4. Quản lý danh mục giao dịch.
5. Quản lý ngân sách.
6. Theo dõi và thống kê tài chính.
7. Hiển thị thông báo trong ứng dụng.
8. Quản lý hồ sơ cá nhân.

### 4.2. Ngoài phạm vi (Out of Scope)

- Kết nối trực tiếp với ngân hàng.
- Tự động đồng bộ giao dịch từ tài khoản ngân hàng.
- Chuyển tiền giữa các tài khoản ngân hàng.
- Thanh toán hóa đơn trực tuyến.
- Quản lý danh mục đầu tư.
- Tư vấn tài chính bằng AI.

## 5. Các bên liên quan (Stakeholders)

| Mã | Stakeholder | Vai trò |
|---|---|---|
| ST-01 | Project Owner | Định hướng và xác định mục tiêu sản phẩm. |
| ST-02 | Business Analyst | Phân tích và tài liệu hóa yêu cầu nghiệp vụ. |
| ST-03 | Developer | Phát triển các chức năng của hệ thống. |
| ST-04 | Tester | Kiểm thử và đánh giá mức độ đáp ứng yêu cầu. |
| ST-05 | End User | Sử dụng ứng dụng và cung cấp phản hồi. |

## 6. Yêu cầu nghiệp vụ (Business Requirements)

Các yêu cầu nghiệp vụ dưới đây mô tả những khả năng mà MoneyMate cần cung cấp để giải quyết các vấn đề đã xác định.

| Mã yêu cầu | Tên yêu cầu | Mô tả nghiệp vụ | Ưu tiên |
|---|---|---|---|
| BR-01 | Quản lý tài khoản | Hệ thống cho phép người dùng đăng ký, đăng nhập và truy cập tài khoản cá nhân. | Must Have |
| BR-02 | Ghi nhận giao dịch | Hệ thống cho phép người dùng ghi nhận các khoản thu nhập và chi tiêu. | Must Have |
| BR-03 | Quản lý giao dịch | Người dùng có thể xem, chỉnh sửa và xóa các giao dịch đã ghi nhận. | Must Have |
| BR-04 | Quản lý ví | Hệ thống cho phép người dùng tạo và quản lý nhiều ví tiền. | Must Have |
| BR-05 | Quản lý danh mục | Người dùng có thể quản lý danh mục phục vụ phân loại giao dịch. | Must Have |
| BR-06 | Quản lý ngân sách | Hệ thống hỗ trợ người dùng thiết lập và theo dõi ngân sách chi tiêu. | Must Have |
| BR-07 | Tổng quan tài chính | Hệ thống cung cấp thông tin tổng quan về thu nhập, chi tiêu và số dư. | Must Have |
| BR-08 | Thống kê tài chính | Hệ thống cung cấp dữ liệu thống kê giúp người dùng đánh giá tình hình thu chi. | Should Have |
| BR-09 | Thông báo | Hệ thống hỗ trợ hiển thị các thông báo trong ứng dụng. | Could Have |
| BR-10 | Quản lý hồ sơ | Người dùng có thể xem và quản lý thông tin hồ sơ cá nhân. | Should Have |

### 6.1. Quy tắc ưu tiên (Priority Definition)

Dự án sử dụng phương pháp MoSCoW để phân loại mức độ ưu tiên:

| Mức độ | Ý nghĩa |
|---|---|
| Must Have | Yêu cầu bắt buộc để sản phẩm đáp ứng mục tiêu chính. |
| Should Have | Yêu cầu quan trọng nhưng không quyết định khả năng vận hành cốt lõi. |
| Could Have | Yêu cầu có thể triển khai nếu còn nguồn lực. |
| Won't Have | Yêu cầu chưa được triển khai trong phiên bản hiện tại. |

**Lưu ý:** Mức độ ưu tiên trong BRD là đánh giá đề xuất cho portfolio, không phải kết quả của một buổi họp xác nhận với khách hàng thực tế.

## 7. Quy tắc nghiệp vụ (Business Rules)

Các quy tắc nghiệp vụ xác định những nguyên tắc mà hệ thống cần tuân thủ khi xử lý dữ liệu tài chính.

| Mã | Quy tắc | Mô tả |
|---|---|---|
| RULE-01 | Xác thực người dùng | Người dùng phải đăng nhập để truy cập dữ liệu thuộc tài khoản cá nhân. |
| RULE-02 | Phân loại giao dịch | Mỗi giao dịch phải được xác định là thu nhập hoặc chi tiêu. |
| RULE-03 | Giá trị giao dịch | Số tiền giao dịch phải lớn hơn 0. |
| RULE-04 | Gắn ví | Giao dịch cần được liên kết với ví tương ứng để phục vụ theo dõi tài chính. |
| RULE-05 | Tính số dư | Số dư ví được xác định dựa trên số dư ban đầu và các giao dịch liên quan. |
| RULE-06 | Phân loại danh mục | Danh mục giao dịch cần phù hợp với loại giao dịch tương ứng. |
| RULE-07 | Theo dõi ngân sách | Chi tiêu được đối chiếu với ngân sách tương ứng theo cấu hình của người dùng. |
| RULE-08 | Bảo mật dữ liệu | Người dùng chỉ được truy cập dữ liệu thuộc tài khoản của mình. |

## 8. Tiêu chí nghiệm thu nghiệp vụ (Business Acceptance Criteria)

Các tiêu chí sau được sử dụng để đánh giá ở cấp độ nghiệp vụ xem hệ thống có đáp ứng nhu cầu chính hay không.

| Mã | Yêu cầu liên quan | Tiêu chí nghiệm thu |
|---|---|---|
| BAC-01 | BR-01 | Người dùng có thể đăng ký và đăng nhập bằng tài khoản hợp lệ. |
| BAC-02 | BR-02 | Người dùng có thể ghi nhận một giao dịch thu nhập hoặc chi tiêu với thông tin hợp lệ. |
| BAC-03 | BR-03 | Người dùng có thể xem và cập nhật thông tin giao dịch đã tạo. |
| BAC-04 | BR-04 | Người dùng có thể tạo và quản lý các ví tiền riêng biệt. |
| BAC-05 | BR-05 | Người dùng có thể quản lý danh mục phục vụ phân loại giao dịch. |
| BAC-06 | BR-06 | Người dùng có thể thiết lập ngân sách và theo dõi mức sử dụng ngân sách. |
| BAC-07 | BR-07 | Hệ thống hiển thị thông tin tổng quan tài chính dựa trên dữ liệu giao dịch. |
| BAC-08 | BR-08 | Người dùng có thể xem thống kê tài chính từ dữ liệu đã ghi nhận. |
| BAC-09 | BR-09 | Hệ thống có thể hiển thị thông báo trong ứng dụng. |
| BAC-10 | BR-10 | Người dùng có thể truy cập và xem thông tin hồ sơ cá nhân. |

## 9. Giả định và ràng buộc (Assumptions & Constraints)

### 9.1. Giả định (Assumptions)

- Người dùng chủ động nhập thông tin giao dịch.
- Người dùng có kết nối Internet khi sử dụng các chức năng cần truy cập Firebase.
- Mỗi tài khoản người dùng có dữ liệu tài chính riêng.
- Người dùng cung cấp thông tin giao dịch chính xác.
- Người dùng có kiến thức cơ bản để sử dụng ứng dụng di động.

### 9.2. Ràng buộc (Constraints)

- Ứng dụng được phát triển bằng Flutter.
- Firebase Authentication được sử dụng để xác thực.
- Cloud Firestore được sử dụng để lưu trữ dữ liệu.
- Số liệu thống kê phụ thuộc vào dữ liệu do người dùng cung cấp.
- Phiên bản hiện tại chưa tích hợp hệ thống ngân hàng bên ngoài.

## 10. Phụ thuộc nghiệp vụ (Business Dependencies)

| Mã | Thành phần phụ thuộc | Mục đích |
|---|---|---|
| DEP-01 | Firebase Authentication | Xác thực và quản lý trạng thái đăng nhập. |
| DEP-02 | Cloud Firestore | Lưu trữ dữ liệu người dùng và giao dịch. |
| DEP-03 | Internet Connection | Hỗ trợ trao đổi dữ liệu với dịch vụ Firebase. |
| DEP-04 | Transaction Data | Cung cấp dữ liệu đầu vào cho thống kê và theo dõi ngân sách. |

## 11. Ma trận truy vết yêu cầu nghiệp vụ (Business Requirement Traceability)

Ma trận dưới đây liên kết các yêu cầu nghiệp vụ với nhóm chức năng tương ứng trong MoneyMate.

| Mã yêu cầu | Nhóm chức năng | Thành phần liên quan |
|---|---|---|
| BR-01 | Authentication | Firebase Authentication |
| BR-02 | Transaction Management | Transaction |
| BR-03 | Transaction Management | Transaction |
| BR-04 | Wallet Management | Wallet |
| BR-05 | Category Management | Category |
| BR-06 | Budget Management | Budget |
| BR-07 | Dashboard | Financial Overview |
| BR-08 | Statistics | Statistics |
| BR-09 | Notifications | Notification |
| BR-10 | Profile Management | Profile |

## 12. Kết luận (Conclusion)

Tài liệu BRD đã xác định các vấn đề nghiệp vụ, mục tiêu, phạm vi và các yêu cầu chính của ứng dụng MoneyMate.

Các yêu cầu nghiệp vụ được xây dựng nhằm đảm bảo sản phẩm tập trung giải quyết nhu cầu quản lý tài chính cá nhân, đồng thời tạo cơ sở cho quá trình phân tích chức năng và kiểm thử hệ thống.

Trong các bước tiếp theo, những yêu cầu này sẽ được phân rã thành các yêu cầu chức năng chi tiết trong tài liệu Functional Requirements Document (FRD).