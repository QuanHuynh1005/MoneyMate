# MoneyMate -- Functional Requirements Document (FRD)

  Thuộc tính      Nội dung
  --------------- ------------------------------------------------------
  Tài liệu        FRD
  Phiên bản       1.0
  Trạng thái      Draft
  Ngày cập nhật   01/12/2026
  Cơ sở           Source code các màn hình, model và service MoneyMate

## 1. Nguyên tắc tài liệu

FRD chỉ mô tả chức năng đã tìm thấy trong source code. Những chức năng
chưa có được ghi ở mục "Chưa triển khai"; những điểm chưa xác minh được
ghi rõ. Các yêu cầu chưa triển khai không được coi là chức năng đang
hoạt động.

## 2. Authentication

### FR-AUTH-01 -- Đăng ký

-   Input: tên, email, mật khẩu, xác nhận mật khẩu.
-   Tên bắt buộc.
-   Email bắt buộc và kiểm tra định dạng cơ bản.
-   Mật khẩu tối thiểu 6 ký tự.
-   Xác nhận mật khẩu bắt buộc và phải trùng.
-   Gọi Firebase Authentication tạo tài khoản; cập nhật displayName và
    reload user.
-   Hiển thị thông báo thành công/lỗi.
-   Source code không tạo Firestore profile document riêng khi đăng ký.

### FR-AUTH-02 -- Đăng nhập

-   Input: email và mật khẩu.
-   Email bắt buộc, kiểm tra định dạng; password bắt buộc.
-   Gọi Firebase signIn.
-   AuthWrapper theo dõi authStateChanges: đang chờ thì loading; có user
    thì Dashboard; không có user thì Login.
-   Lỗi xác thực/network được thông báo.

### FR-AUTH-03 -- Quên mật khẩu

-   Email bắt buộc, kiểm tra định dạng.
-   Gọi `sendPasswordResetEmail`.
-   Hiển thị kết quả gửi email hoặc thông báo lỗi.

### FR-AUTH-04 -- Đăng xuất

-   Người dùng chọn logout và xác nhận tại các màn hình có xác nhận.
-   Gọi Firebase signOut.
-   AuthWrapper đưa người dùng về Login.

## 3. Dashboard

### FR-DASH-01 -- Tổng quan

-   Tổng thu = tổng amount của income.
-   Tổng chi = tổng amount của expense.
-   Dashboard balance = tổng thu − tổng chi.
-   Không cộng số dư ban đầu của ví vào Dashboard balance.

### FR-DASH-02 -- Giao dịch gần đây

Hiển thị tối đa 3 giao dịch gần nhất theo date giảm dần.

### FR-DASH-03 -- Quick actions

-   Add Income mở form giao dịch với type income.
-   Add Expense mở form giao dịch với type expense.
-   Statistics mở màn hình thống kê.

### FR-DASH-04 -- Điều hướng

Bottom navigation gồm Home, Transactions, Categories, Wallets, Budgets,
Statistics. Notifications và Profile được mở từ icon trên Dashboard
AppBar.

### FR-DASH-05 -- Trạng thái

Có loading/error state cho stream và badge unread notification; badge
hiển thị tối đa `99+`.

## 4. Transactions

### FR-TR-01 -- Thêm giao dịch

Input: \| Field \| Validation / hành vi \| \|---\|---\| \| Title \| Bắt
buộc; trim; không rỗng \| \| Amount \| Bắt buộc; parse số; \>0 \| \|
Type \| Income hoặc Expense \| \| Category \| Bắt buộc; lọc theo type \|
\| Wallet \| Bắt buộc \| \| Date \| Mặc định ngày hiện tại; date picker
2000--2100 \| \| Note \| Không bắt buộc \|

Amount được parse sau khi bỏ dấu phẩy. Khi lưu, title/note được trim.
Lưu thành công hiển thị snackbar và đóng form.

### FR-TR-02 -- Chọn loại và danh mục

Khi đổi Income/Expense, category list lọc theo type. Nếu category hiện
tại không phù hợp, form chọn category hợp lệ đầu tiên nếu có.

### FR-TR-03 -- Chọn ví

Form tải danh sách ví và chọn ví hợp lệ; nếu lựa chọn cũ không còn, chọn
ví đầu tiên nếu có.

### FR-TR-04 -- Sửa giao dịch

Form điền dữ liệu giao dịch hiện tại và cập nhật document theo id.
`toMap()` ghi `createdAt` bằng serverTimestamp nên update có thể ghi lại
createdAt.

### FR-TR-05 -- Xóa giao dịch

Có xác nhận xóa; sau đó service xóa document theo id.

### FR-TR-06 -- Tìm kiếm/lọc

-   Search title, note, category; không phân biệt hoa/thường.
-   Type filter: All/Income/Expense.
-   Category filter: All hoặc category.
-   Date range; ngày kết thúc được tính đến cuối ngày.
-   Các điều kiện lọc kết hợp AND.
-   Search thực hiện khi nhấn Search hoặc submit bàn phím.
-   Clear reset các filter.

### FR-TR-07 -- Summary

Tổng thu và tổng chi trên Transactions screen tính toàn bộ transactions,
không chỉ kết quả đang lọc.

### FR-TR-08 -- List states

Có loading, error, empty list và empty filtered result.

## 5. Wallets

### FR-WAL-01 -- Thêm ví

Input: name, initialBalance, type, màu preset. - Name không rỗng. -
InitialBalance \>= 0. - Type: cash/bank/e_wallet/other. - Name không
trùng không phân biệt hoa/thường.

### FR-WAL-02 -- Sửa ví

Cho phép sửa thông tin ví; kiểm tra tên trùng loại trừ ví hiện tại.

### FR-WAL-03 -- Số dư ví

`balance = initialBalance + linked income - linked expense` Tổng số dư
ví là tổng balance của tất cả ví. Giao dịch được liên kết qua walletId.

### FR-WAL-04 -- Xóa ví

Màn hình xác nhận xóa và chặn xóa nếu có transaction dùng walletId đó.
Service delete riêng không tự kiểm tra liên kết.

### FR-WAL-05 -- Danh sách

Hiển thị số lượng ví, tổng số dư, loading/error/empty; số dư âm có màu
cảnh báo.

## 6. Categories

### FR-CAT-01 -- Xem danh mục

Có tab Income và Expense; mặc định Expense.

### FR-CAT-02 -- Thêm danh mục

-   Name trim, không rỗng, UI giới hạn 30 ký tự.
-   Type income/expense.
-   Tên không trùng trong cùng type, không phân biệt hoa/thường.
-   Cùng tên ở type khác nhau được phép.
-   Icon/color mặc định được gán; UI không cung cấp tùy chỉnh đầy đủ.

### FR-CAT-03 -- Sửa danh mục

Cho phép sửa tên; giữ type/icon/color.

### FR-CAT-04 -- Xóa danh mục

Có xác nhận và gọi service delete. Service chưa kiểm tra giao dịch/ngân
sách đang tham chiếu danh mục.

### FR-CAT-05 -- Trạng thái

Có loading/error/empty và thao tác thêm danh mục.

## 7. Budgets

### FR-BUD-01 -- Thêm ngân sách

-   Category phải là danh mục Expense.
-   Limit amount \>0.
-   Month dạng `YYYY-MM`, mặc định tháng hiện tại.
-   Month picker giới hạn 2020--2100.

### FR-BUD-02 -- Sửa ngân sách

Cho phép sửa category, limit, month; duplicate check loại trừ budget
hiện tại.

### FR-BUD-03 -- Duplicate

Chặn budget trùng category + month theo kiểm tra hiện tại. Kiểm tra phía
client/service, chưa đảm bảo atomic.

### FR-BUD-04 -- Spent

Spent = tổng transaction expense có category trùng tên budget category
và date thuộc budget month. Không lọc theo wallet.

### FR-BUD-05 -- Remaining/progress

-   Remaining = limit − spent.
-   Progress = spent / limit, giới hạn hiển thị từ 0 đến 1.
-   Vượt limit hiển thị trạng thái cảnh báo.

### FR-BUD-06 -- Notification theo ngưỡng

-   =80%: warning, ID `budget_{budgetId}_80`.

-   =100%: danger, ID `budget_{budgetId}_100`.

-   Tạo notification kiểm tra ID tồn tại để tránh tạo lặp cùng ID.

Các giới hạn hiện có: - Kiểm tra ngưỡng chạy từ Budgets screen khi dữ
liệu thay đổi. - Signature kiểm tra gồm budget id, limit và spent; thay
đổi category/month nhưng signature không đổi có thể không trigger kiểm
tra. - Notification ID đã tồn tại thì không tạo lại cùng ngưỡng. -
Budget lưu category bằng tên, không phải categoryId. - Budget gửi type
`danger`, Notifications screen nhận diện `exceeded` là loại đỏ; type
chưa thống nhất.

### FR-BUD-07 -- Xóa ngân sách

Có xác nhận và xóa document theo id.

## 8. Statistics

### FR-STAT-01 -- Chọn tháng

Mặc định tháng hiện tại; có điều khiển chuyển tháng trước/sau.

### FR-STAT-02 -- Tổng hợp

Trong tháng được chọn hiển thị total income, total expense và net =
income − expense.

### FR-STAT-03 -- Chi tiêu theo danh mục

Expense được nhóm theo category, sắp xếp giảm dần; percentage = category
expense / total expense.

### FR-STAT-04 -- Biểu đồ / empty

Có summary cards và thanh so sánh income/expense theo tỷ lệ; hiển thị
empty state khi không có expense.

## 9. Notifications

### FR-NOT-01 -- Danh sách

Stream notification sắp xếp createdAt giảm dần.

### FR-NOT-02 -- Đánh dấu đã đọc

Tap một notification để mark read; có thao tác mark all read dùng batch.

### FR-NOT-03 -- Xóa

Vuốt trái để xóa notification; hiện không có confirm dialog.

### FR-NOT-04 -- Hiển thị

Thông tin gồm title, message, type, budgetId, isRead, createdAt.
createdAt null hiển thị "Vừa xong".

### FR-NOT-05 -- Màu theo type

UI nhận diện `exceeded` là đỏ; các type khác hiển thị màu cảnh báo.
Budget gửi `danger` cho ngưỡng 100%, cần thống nhất.

## 10. Profile

### FR-PRO-01 -- Xem profile

Hiển thị Firebase displayName/email; có fallback khi thiếu dữ liệu.

### FR-PRO-02 -- Sửa tên hiển thị

Name trim, bắt buộc, giới hạn UI 40 ký tự. Cập nhật Firebase displayName
và reload user.

### FR-PRO-03 -- Reset password

Gửi email reset tới email hiện tại; hiển thị thông báo thành công/lỗi.

### FR-PRO-04 -- Logout

Có xác nhận và gọi signOut.

### FR-PRO-05 -- About

Hiển thị phần giới thiệu MoneyMate tĩnh.

## 11. Data model

  ---------------------------------------------------------------------
  Model                              Trường chính
  ---------------------------------- ----------------------------------
  MoneyTransaction                   id, title, amount, type, category,
                                     note, date, walletId, createdAt

  MoneyWallet                        id, name, type, initialBalance,
                                     iconCodePoint, colorValue,
                                     createdAt

  MoneyCategory                      id, name, type, iconCodePoint,
                                     colorValue, createdAt

  MoneyBudget                        id, category, limitAmount, month,
                                     createdAt

  AppNotification                    id, title, message, type,
                                     budgetId, isRead, createdAt
  ---------------------------------------------------------------------

Service truy cập Firestore dưới `users/{uid}/...`. Cấu trúc chính xác
của deployed rules chưa được xác minh.

## 12. Chức năng chưa triển khai

Không thuộc chức năng hiện tại: - Kết nối ngân hàng / tự động import
giao dịch. - Chuyển tiền / thanh toán. - Chia sẻ ví hoặc ngân sách. -
Push notification. - Xuất Excel/PDF. - Dự báo tài chính / AI. - Đổi
email, xóa tài khoản, xác minh email. - Tùy chỉnh icon/color category
đầy đủ trên UI.

## 13. Yêu cầu phi chức năng -- trạng thái

Các mục này là điểm cần kiểm thử/xác minh, không phải khẳng định đã
đạt: - Security Rules: chưa xác minh cấu hình đang deploy. - Hiệu năng
với dữ liệu lớn: chưa đo. - Khả năng tương thích nhiều kích thước màn
hình: cần kiểm thử. - Unit/widget/integration test cho nghiệp vụ: chưa
có bằng chứng đầy đủ. - Test hiện tại chỉ kiểm tra `MoneyMateApp` không
null, chưa pump widget hoặc assert UI.

## 14. Traceability BRD -- FRD

  BRD     FRD
  ------- --------------------------------------------------
  BR-01   FR-AUTH-01 đến FR-AUTH-04
  BR-02   FR-TR-01 đến FR-TR-08
  BR-03   FR-CAT-01 đến FR-CAT-05
  BR-04   FR-WAL-01 đến FR-WAL-05
  BR-05   FR-BUD-01 đến FR-BUD-07
  BR-06   FR-DASH-01 đến FR-DASH-05
  BR-07   FR-STAT-01 đến FR-STAT-04
  BR-08   FR-BUD-06, FR-NOT-01 đến FR-NOT-05
  BR-09   FR-CAT-01 đến FR-CAT-05, FR-WAL-01 đến FR-WAL-05

## 14. Ghi chú kiểm thử

FRD có thể dùng làm cơ sở tạo test scenario và test case cho các chức
năng hiện có. Chưa ghi kết quả pass/fail trong tài liệu này; cần thực
hiện kiểm thử thực tế và lưu evidence trước khi kết luận.
