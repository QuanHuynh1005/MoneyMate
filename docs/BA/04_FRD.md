# FUNCTIONAL REQUIREMENTS DOCUMENT (FRD)
## Dự án: MoneyMate – Ứng dụng quản lý tài chính cá nhân

**Phiên bản:** 1.0  
**Loại tài liệu:** Functional Requirements Document (FRD)  
**Phương pháp:** Reverse Engineering  
**Trạng thái:** Draft  
**Ngày cập nhật:** 01/12/2026

---

## 1. Giới thiệu

### 1.1. Mục đích tài liệu

Tài liệu Functional Requirements Document (FRD) mô tả các yêu cầu chức năng của ứng dụng MoneyMate dựa trên việc phân tích hệ thống hiện có.

Tài liệu nhằm:
- Mô tả các chức năng mà hệ thống cung cấp.
- Xác định hành vi và luồng xử lý của từng chức năng.
- Xác định dữ liệu đầu vào, đầu ra và các quy tắc xử lý.
- Làm cơ sở xây dựng Use Case, User Story và Test Case.
- Thể hiện khả năng phân tích và tài liệu hóa yêu cầu của Business Analyst.

### 1.2. Phạm vi tài liệu

Tài liệu tập trung vào các nhóm chức năng:

1. Authentication – Xác thực người dùng.
2. Dashboard – Tổng quan tài chính.
3. Transaction Management – Quản lý giao dịch.
4. Wallet Management – Quản lý ví.
5. Category Management – Quản lý danh mục.
6. Budget Management – Quản lý ngân sách.
7. Statistics – Thống kê tài chính.
8. Notification – Thông báo trong ứng dụng.
9. Profile – Quản lý thông tin cá nhân.

**Lưu ý:** Đây là tài liệu phân tích ngược từ sản phẩm đã phát triển, không phải tài liệu yêu cầu được lập trước khi bắt đầu coding.

### 1.3. Đối tượng sử dụng

- Business Analyst
- Developer
- Tester
- Người xem xét tài liệu dự án

---

## 2. Tổng quan hệ thống

MoneyMate là ứng dụng quản lý tài chính cá nhân, hỗ trợ người dùng theo dõi thu nhập, chi tiêu, quản lý ví, danh mục và ngân sách.

Hệ thống hướng đến việc giúp người dùng:
- Ghi nhận các khoản thu nhập và chi tiêu.
- Theo dõi tình hình tài chính cá nhân.
- Quản lý các ví tiền.
- Phân loại giao dịch.
- Thiết lập và theo dõi ngân sách.
- Xem thống kê thu chi.
- Nhận thông báo trong ứng dụng.

### 2.1. Actor

| Actor ID | Actor | Mô tả |
|---|---|---|
| ACT-01 | Guest | Người chưa đăng nhập |
| ACT-02 | Registered User | Người dùng đã đăng nhập |

### 2.2. Phân quyền tổng quan

| Chức năng | Guest | Registered User |
|---|---|---|
| Đăng ký | Có | Không áp dụng |
| Đăng nhập | Có | Không áp dụng |
| Quên mật khẩu | Có | Có thể sử dụng |
| Xem Dashboard | Không | Có |
| Quản lý giao dịch | Không | Có |
| Quản lý ví | Không | Có |
| Quản lý danh mục | Không | Có |
| Quản lý ngân sách | Không | Có |
| Xem thống kê | Không | Có |
| Xem thông báo | Không | Có |
| Xem hồ sơ | Không | Có |

---

## 3. Danh sách yêu cầu chức năng

| Requirement ID | Chức năng | Mô tả |
|---|---|---|
| FR-AUTH-01 | Register | Đăng ký tài khoản |
| FR-AUTH-02 | Login | Đăng nhập |
| FR-AUTH-03 | Forgot Password | Khôi phục mật khẩu |
| FR-AUTH-04 | Logout | Đăng xuất |
| FR-DASH-01 | Dashboard Overview | Xem tổng quan tài chính |
| FR-TRANS-01 | Add Transaction | Thêm giao dịch |
| FR-TRANS-02 | View Transactions | Xem danh sách giao dịch |
| FR-TRANS-03 | Edit Transaction | Chỉnh sửa giao dịch |
| FR-TRANS-04 | Delete Transaction | Xóa giao dịch |
| FR-WALLET-01 | Wallet Management | Quản lý ví |
| FR-CAT-01 | Category Management | Quản lý danh mục |
| FR-BUD-01 | Budget Management | Quản lý ngân sách |
| FR-STAT-01 | Financial Statistics | Xem thống kê tài chính |
| FR-NOTI-01 | In-app Notifications | Xem thông báo trong ứng dụng |
| FR-PRO-01 | Profile | Xem thông tin hồ sơ |

---

## 4. Chi tiết yêu cầu chức năng

### 4.1. Authentication – Xác thực người dùng

#### FR-AUTH-01: Register

**Mô tả:**  
Hệ thống cho phép người dùng tạo tài khoản mới để sử dụng MoneyMate.

**Actor:** Guest

**Pre-condition:**
- Người dùng chưa đăng nhập.
- Người dùng đang ở màn hình đăng ký.

**Input:**
- Email.
- Mật khẩu.
- Các thông tin đăng ký khác nếu màn hình hiện tại yêu cầu.

**Main Flow:**
1. Người dùng mở màn hình đăng ký.
2. Người dùng nhập thông tin đăng ký.
3. Người dùng nhấn nút đăng ký.
4. Hệ thống kiểm tra thông tin đầu vào.
5. Hệ thống gửi yêu cầu tạo tài khoản đến Firebase Authentication.
6. Hệ thống thông báo kết quả đăng ký.

**Alternative Flow:**
- A1: Thông tin đầu vào không hợp lệ → Hệ thống hiển thị thông báo lỗi.
- A2: Email đã được sử dụng → Hệ thống thông báo đăng ký thất bại.
- A3: Lỗi kết nối hoặc lỗi từ Firebase → Hệ thống hiển thị thông báo phù hợp.

**Output:**
- Tài khoản được tạo thành công hoặc thông báo lỗi.

**Post-condition:**
- Tài khoản người dùng được tạo nếu đăng ký thành công.

#### FR-AUTH-02: Login

**Mô tả:**  
Cho phép người dùng đăng nhập vào hệ thống bằng tài khoản đã đăng ký.

**Actor:** Guest

**Pre-condition:**
- Người dùng đã có tài khoản.
- Người dùng chưa đăng nhập.

**Input:**
- Email.
- Mật khẩu.

**Main Flow:**
1. Người dùng mở màn hình đăng nhập.
2. Người dùng nhập email và mật khẩu.
3. Người dùng nhấn nút đăng nhập.
4. Hệ thống gửi thông tin xác thực đến Firebase Authentication.
5. Firebase xác thực thông tin tài khoản.
6. Hệ thống chuyển người dùng đến màn hình chính nếu đăng nhập thành công.

**Alternative Flow:**
- A1: Email hoặc mật khẩu không chính xác → Hiển thị thông báo lỗi.
- A2: Thiếu thông tin đăng nhập → Yêu cầu người dùng nhập đầy đủ.
- A3: Lỗi xác thực hoặc kết nối → Hiển thị thông báo phù hợp.

**Output:**
- Trạng thái đăng nhập thành công hoặc thất bại.

#### FR-AUTH-03: Forgot Password

**Mô tả:**  
Cho phép người dùng yêu cầu khôi phục mật khẩu thông qua email.

**Actor:** Guest / Registered User

**Main Flow:**
1. Người dùng chọn chức năng quên mật khẩu.
2. Người dùng nhập email đã đăng ký.
3. Người dùng gửi yêu cầu.
4. Hệ thống gửi yêu cầu đến Firebase Authentication.
5. Hệ thống thông báo kết quả gửi email khôi phục.

**Alternative Flow:**
- A1: Email không hợp lệ → Hiển thị thông báo lỗi.
- A2: Không thể gửi yêu cầu → Hiển thị thông báo lỗi.

#### FR-AUTH-04: Logout

**Mô tả:**  
Cho phép người dùng đăng xuất khỏi tài khoản hiện tại.

**Actor:** Registered User

**Main Flow:**
1. Người dùng mở màn hình Profile.
2. Người dùng chọn đăng xuất.
3. Hệ thống thực hiện đăng xuất khỏi Firebase Authentication.
4. Hệ thống chuyển người dùng về màn hình đăng nhập.

**Post-condition:**
- Phiên đăng nhập hiện tại kết thúc.

---

### 4.2. Dashboard – Tổng quan tài chính

#### FR-DASH-01: Dashboard Overview

**Mô tả:**  
Hệ thống hiển thị thông tin tổng quan về tình hình tài chính của người dùng.

**Actor:** Registered User

**Pre-condition:**
- Người dùng đã đăng nhập.

**Main Flow:**
1. Người dùng truy cập Dashboard.
2. Hệ thống lấy dữ liệu giao dịch.
3. Hệ thống tính toán tổng thu nhập.
4. Hệ thống tính toán tổng chi tiêu.
5. Hệ thống xác định số dư dựa trên tổng thu và tổng chi.
6. Hệ thống hiển thị thông tin tổng quan.
7. Hệ thống hiển thị các giao dịch gần đây.

**Business Rules:**
- Số dư được xác định bằng tổng thu nhập trừ tổng chi tiêu.
- Danh sách giao dịch gần đây hiển thị tối đa 3 giao dịch theo thiết kế hiện tại.

**Output:**
- Tổng số dư.
- Tổng thu nhập.
- Tổng chi tiêu.
- Danh sách giao dịch gần đây.

---

### 4.3. Transaction Management – Quản lý giao dịch

#### FR-TRANS-01: Add Transaction

**Mô tả:**  
Cho phép người dùng thêm một giao dịch thu nhập hoặc chi tiêu.

**Actor:** Registered User

**Pre-condition:**
- Người dùng đã đăng nhập.
- Người dùng đang ở màn hình thêm giao dịch.

**Input:**
- Loại giao dịch: Income hoặc Expense.
- Tên giao dịch.
- Số tiền.
- Danh mục.
- Ngày giao dịch.
- Ghi chú (nếu có).
- Thông tin ví (nếu được yêu cầu trong luồng hiện tại).

**Main Flow:**
1. Người dùng chọn loại giao dịch.
2. Người dùng nhập tên giao dịch.
3. Người dùng nhập số tiền.
4. Người dùng chọn danh mục phù hợp.
5. Người dùng chọn ngày giao dịch.
6. Người dùng nhập ghi chú nếu cần.
7. Người dùng nhấn nút lưu.
8. Hệ thống kiểm tra dữ liệu.
9. Hệ thống lưu giao dịch.
10. Hệ thống thông báo kết quả.

**Alternative Flow:**
- A1: Thiếu thông tin bắt buộc → Hệ thống yêu cầu bổ sung.
- A2: Số tiền không hợp lệ → Hệ thống thông báo lỗi.
- A3: Lưu dữ liệu thất bại → Hệ thống thông báo lỗi.

**Output:**
- Giao dịch mới được lưu thành công hoặc thông báo lỗi.

#### FR-TRANS-02: View Transactions

**Mô tả:**  
Cho phép người dùng xem danh sách các giao dịch đã ghi nhận.

**Main Flow:**
1. Người dùng truy cập màn hình Transactions.
2. Hệ thống truy xuất danh sách giao dịch.
3. Hệ thống hiển thị thông tin giao dịch.
4. Người dùng chọn một giao dịch để xem thông tin chi tiết nếu giao diện hỗ trợ.

**Output:**
- Danh sách giao dịch của người dùng.

#### FR-TRANS-03: Edit Transaction

**Mô tả:**  
Cho phép người dùng chỉnh sửa thông tin giao dịch đã tồn tại.

**Main Flow:**
1. Người dùng chọn giao dịch cần chỉnh sửa.
2. Hệ thống hiển thị thông tin hiện tại.
3. Người dùng cập nhật thông tin.
4. Người dùng lưu thay đổi.
5. Hệ thống kiểm tra dữ liệu.
6. Hệ thống cập nhật giao dịch.
7. Hệ thống thông báo kết quả.

#### FR-TRANS-04: Delete Transaction

**Mô tả:**  
Cho phép người dùng xóa giao dịch đã tồn tại.

**Main Flow:**
1. Người dùng chọn giao dịch cần xóa.
2. Người dùng thực hiện thao tác xóa.
3. Hệ thống xử lý yêu cầu xóa.
4. Hệ thống cập nhật danh sách giao dịch.
5. Hệ thống thông báo kết quả.

**Post-condition:**
- Giao dịch không còn xuất hiện trong danh sách sau khi xóa thành công.

---

### 4.4. Wallet Management – Quản lý ví

#### FR-WALLET-01: Wallet Management

**Mô tả:**  
Cho phép người dùng quản lý các ví tài chính cá nhân.

**Actor:** Registered User

**Nhóm thao tác cần mô tả:**
- Xem danh sách ví.
- Thêm ví.
- Chỉnh sửa ví.
- Xóa ví.
- Xem thông tin ví.

**Main Flow tổng quát:**
1. Người dùng truy cập màn hình Wallets.
2. Hệ thống hiển thị danh sách ví.
3. Người dùng chọn thao tác quản lý ví.
4. Hệ thống tiếp nhận dữ liệu hoặc yêu cầu thao tác.
5. Hệ thống kiểm tra dữ liệu.
6. Hệ thống lưu thay đổi.
7. Hệ thống hiển thị kết quả.

**Input dự kiến:**
- Tên ví.
- Số dư hoặc thông tin số dư ban đầu nếu có.
- Loại ví hoặc mô tả nếu màn hình hỗ trợ.

**Lưu ý:** Cần kiểm tra code để xác định chính xác các thao tác và trường dữ liệu mà phiên bản hiện tại hỗ trợ.

---

### 4.5. Category Management – Quản lý danh mục

#### FR-CAT-01: Category Management

**Mô tả:**  
Cho phép người dùng quản lý danh mục được sử dụng để phân loại giao dịch.

**Actor:** Registered User

**Danh mục giao dịch hiện có theo thiết kế:**

**Expense:**
- Food.
- Transport.
- Shopping.
- Entertainment.
- Health.
- Education.
- Bills.
- Other.

**Income:**
- Salary.
- Bonus.
- Investment.
- Business.
- Gift.
- Other.

**Nhóm thao tác:**
- Xem danh sách danh mục.
- Thêm danh mục.
- Chỉnh sửa danh mục.
- Xóa danh mục.

**Main Flow tổng quát:**
1. Người dùng truy cập màn hình Categories.
2. Hệ thống hiển thị danh sách danh mục.
3. Người dùng chọn thao tác cần thực hiện.
4. Người dùng nhập hoặc cập nhật thông tin danh mục.
5. Hệ thống kiểm tra dữ liệu.
6. Hệ thống lưu thay đổi.
7. Hệ thống cập nhật danh sách danh mục.

**Lưu ý:** Cần xác minh chính xác các thao tác được hỗ trợ trong code hiện tại.

---

### 4.6. Budget Management – Quản lý ngân sách

#### FR-BUD-01: Budget Management

**Mô tả:**  
Cho phép người dùng thiết lập và theo dõi ngân sách tài chính.

**Actor:** Registered User

**Nhóm thao tác:**
- Xem danh sách ngân sách.
- Tạo ngân sách.
- Chỉnh sửa ngân sách.
- Xóa ngân sách.
- Theo dõi tình trạng sử dụng ngân sách.

**Input dự kiến:**
- Tên ngân sách.
- Hạn mức ngân sách.
- Danh mục liên quan nếu có.
- Thời gian áp dụng nếu có.

**Main Flow tổng quát:**
1. Người dùng truy cập màn hình Budgets.
2. Hệ thống hiển thị danh sách ngân sách.
3. Người dùng chọn thao tác quản lý.
4. Người dùng nhập thông tin ngân sách.
5. Hệ thống kiểm tra dữ liệu.
6. Hệ thống lưu ngân sách.
7. Hệ thống cập nhật thông tin ngân sách.

**Lưu ý:** Cần xác minh cách tính mức sử dụng ngân sách, chu kỳ ngân sách và điều kiện cảnh báo trong code. Không mặc định hệ thống có cảnh báo vượt ngân sách nếu chưa được triển khai.

---

### 4.7. Statistics – Thống kê tài chính

#### FR-STAT-01: Financial Statistics

**Mô tả:**  
Cho phép người dùng theo dõi dữ liệu thu nhập và chi tiêu thông qua màn hình thống kê.

**Actor:** Registered User

**Main Flow:**
1. Người dùng truy cập màn hình Statistics.
2. Hệ thống truy xuất dữ liệu giao dịch.
3. Hệ thống tổng hợp dữ liệu thu nhập và chi tiêu.
4. Hệ thống hiển thị dữ liệu thống kê.
5. Người dùng xem kết quả thống kê.

**Output dự kiến:**
- Tổng thu nhập.
- Tổng chi tiêu.
- Dữ liệu phân tích thu chi.
- Biểu đồ thống kê nếu được hỗ trợ trong giao diện hiện tại.

**Lưu ý:** Cần xác minh bộ lọc thời gian, cách nhóm dữ liệu và loại biểu đồ thực tế.

---

### 4.8. Notification – Thông báo trong ứng dụng

#### FR-NOTI-01: In-app Notifications

**Mô tả:**  
Cho phép người dùng xem các thông báo được lưu và hiển thị trong ứng dụng.

**Actor:** Registered User

**Main Flow:**
1. Người dùng truy cập màn hình Notifications.
2. Hệ thống truy xuất danh sách thông báo.
3. Hệ thống hiển thị các thông báo.
4. Người dùng xem nội dung thông báo.

**Output:**
- Danh sách thông báo trong ứng dụng.

**Phạm vi:**
- Tài liệu này mô tả thông báo trong ứng dụng.
- Không mặc định hệ thống hỗ trợ Push Notification của hệ điều hành.

---

### 4.9. Profile – Hồ sơ người dùng

#### FR-PRO-01: Profile

**Mô tả:**  
Cho phép người dùng truy cập màn hình hồ sơ cá nhân.

**Actor:** Registered User

**Main Flow:**
1. Người dùng truy cập màn hình Profile.
2. Hệ thống hiển thị thông tin hồ sơ hiện có.
3. Người dùng có thể thực hiện các thao tác được hỗ trợ trên màn hình.

**Lưu ý:** Cần xác minh màn hình hiện tại chỉ hiển thị thông tin hay còn hỗ trợ chỉnh sửa hồ sơ. Không xem chức năng cập nhật hồ sơ là chức năng đã triển khai nếu chưa có trong code.

---

## 5. Business Rules

| Rule ID | Business Rule | Mô tả |
|---|---|---|
| BR-01 | Transaction Type | Giao dịch thuộc một trong hai loại: Income hoặc Expense |
| BR-02 | Transaction Amount | Số tiền giao dịch phải là dữ liệu hợp lệ |
| BR-03 | Transaction Category | Danh mục cần phù hợp với loại giao dịch |
| BR-04 | Balance Calculation | Số dư = Tổng thu nhập - Tổng chi tiêu |
| BR-05 | User Authentication | Người dùng cần đăng nhập để sử dụng chức năng tài chính |
| BR-06 | User Data Access | Dữ liệu tài chính cần được phân tách theo tài khoản người dùng |

**Lưu ý:** Các quy tắc trên là quy tắc phân tích đề xuất từ mục tiêu sản phẩm. Cần đối chiếu code và Firebase Rules trước khi xác nhận là quy tắc đã được hệ thống thực thi.

---

## 6. Validation Rules

| Validation ID | Trường dữ liệu | Quy tắc cần kiểm tra |
|---|---|---|
| VAL-01 | Email | Đúng định dạng email |
| VAL-02 | Password | Đáp ứng yêu cầu mật khẩu của hệ thống |
| VAL-03 | Transaction Title | Không để trống nếu là trường bắt buộc |
| VAL-04 | Transaction Amount | Là số hợp lệ và lớn hơn 0 |
| VAL-05 | Transaction Type | Chỉ nhận Income hoặc Expense |
| VAL-06 | Transaction Date | Là ngày hợp lệ |
| VAL-07 | Budget Limit | Là số tiền hợp lệ nếu được yêu cầu |

Các validation cần được đối chiếu với logic thực tế trong ứng dụng trước khi đưa vào phiên bản tài liệu cuối cùng.

---

## 7. Non-functional Requirements

| NFR ID | Nhóm | Yêu cầu |
|---|---|---|
| NFR-01 | Usability | Giao diện cần dễ sử dụng trên thiết bị di động |
| NFR-02 | Performance | Các thao tác xem và cập nhật dữ liệu cần có thời gian phản hồi phù hợp |
| NFR-03 | Security | Chỉ người dùng được xác thực mới được truy cập chức năng cần đăng nhập |
| NFR-04 | Data Integrity | Dữ liệu giao dịch cần được lưu trữ nhất quán |
| NFR-05 | Compatibility | Ứng dụng cần hoạt động trên nền tảng được hỗ trợ |
| NFR-06 | Maintainability | Cấu trúc mã nguồn cần hỗ trợ bảo trì và mở rộng |

---

## 8. Requirement Traceability

| Business Requirement | Functional Requirement liên quan |
|---|---|
| BRD-01: Quản lý thu chi cá nhân | FR-TRANS-01, FR-TRANS-02, FR-TRANS-03, FR-TRANS-04 |
| BRD-02: Theo dõi tình hình tài chính | FR-DASH-01, FR-STAT-01 |
| BRD-03: Quản lý ví | FR-WALLET-01 |
| BRD-04: Phân loại giao dịch | FR-CAT-01 |
| BRD-05: Kiểm soát ngân sách | FR-BUD-01 |
| BRD-06: Quản lý tài khoản | FR-AUTH-01, FR-AUTH-02, FR-AUTH-03, FR-AUTH-04, FR-PRO-01 |

**Lưu ý:** Các mã BRD cần được đồng bộ với mã yêu cầu thực tế trong tài liệu `03_BRD.md`.

---

## 9. Assumptions & Limitations

### 9.1. Assumptions

- Người dùng có thiết bị tương thích để cài đặt hoặc sử dụng ứng dụng.
- Người dùng có kết nối Internet khi cần xác thực hoặc đồng bộ dữ liệu.
- Firebase được sử dụng làm dịch vụ xác thực và lưu trữ dữ liệu theo cấu hình hiện tại.

### 9.2. Limitations

- Tài liệu được xây dựng thông qua phân tích ngược từ sản phẩm hiện có.
- Một số yêu cầu cần được xác minh trực tiếp từ mã nguồn.
- Tài liệu không khẳng định đã có phỏng vấn người dùng hoặc xác nhận yêu cầu từ khách hàng thực tế.
- Các chức năng chưa triển khai không được xem là chức năng hiện hữu của hệ thống.

---

## 10. Open Issues – Các điểm cần xác minh

| Issue ID | Nội dung cần xác minh | Trạng thái |
|---|---|---|
| OI-01 | Các trường bắt buộc khi tạo giao dịch | Pending |
| OI-02 | Có hỗ trợ lọc và tìm kiếm giao dịch không | Pending |
| OI-03 | Các thao tác cụ thể của Wallet Management | Pending |
| OI-04 | Có thể thêm, sửa, xóa danh mục không | Pending |
| OI-05 | Cách tính và chu kỳ ngân sách | Pending |
| OI-06 | Các bộ lọc và biểu đồ trong Statistics | Pending |
| OI-07 | Có chỉnh sửa thông tin Profile không | Pending |
| OI-08 | Firebase Security Rules có giới hạn dữ liệu theo UID không | Pending |

---

## 11. Document Status

| Phiên bản | Ngày | Nội dung |
|---|---|---|
| 1.0 | 01/12/2026 | Tạo bản FRD đầu tiên dựa trên phân tích ngược MoneyMate |

**End of Document**