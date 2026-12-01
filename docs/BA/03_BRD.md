# MoneyMate -- Business Requirements Document (BRD)

  Thuộc tính      Nội dung
  --------------- -----------------------------------------------
  Tài liệu        BRD
  Phiên bản       1.0
  Trạng thái      Draft
  Ngày cập nhật   01/12/2026
  Cơ sở           Chức năng hiện có trong source code MoneyMate

## 1. Mục đích

BRD này ghi nhận phạm vi nghiệp vụ MoneyMate đang hỗ trợ theo ứng dụng
đã xây dựng. Vì dự án được mô tả theo source code, các mục tiêu và nhu
cầu không có tài liệu xác nhận từ người dùng được xem là mô tả mục đích
của chức năng, không phải kết quả khảo sát.

## 2. Mô tả nghiệp vụ hiện tại

MoneyMate cho phép người dùng: - Đăng ký/đăng nhập và quản lý phiên. -
Ghi nhận giao dịch thu và chi. - Phân loại giao dịch theo danh mục. -
Gắn giao dịch với ví. - Thiết lập ngân sách chi theo danh mục và
tháng. - Xem tổng hợp thu/chi và thống kê theo tháng. - Nhận và quản lý
thông báo trong ứng dụng. - Xem/sửa một số thông tin hồ sơ.

## 3. Phạm vi

### 3.1 Phạm vi hiện có

  -----------------------------------------------------------------------
  ID                      Nhóm nghiệp vụ          Mô tả
  ----------------------- ----------------------- -----------------------
  BR-01                   Tài khoản               Đăng ký, đăng nhập,
                                                  quên mật khẩu, đăng
                                                  xuất

  BR-02                   Giao dịch               CRUD giao dịch thu/chi

  BR-03                   Danh mục                Quản lý danh mục
                                                  income/expense

  BR-04                   Ví                      Quản lý ví và tính số
                                                  dư

  BR-05                   Ngân sách               Quản lý hạn mức theo
                                                  danh mục chi và tháng

  BR-06                   Tổng quan               Dashboard tổng
                                                  thu/chi/số dư và giao
                                                  dịch gần đây

  BR-07                   Thống kê                Tổng hợp theo tháng và
                                                  theo danh mục chi

  BR-08                   Thông báo               Thông báo ngân sách
                                                  trong ứng dụng và thao
                                                  tác đọc/xóa

  BR-09                   Hồ sơ                   Xem thông tin, sửa
                                                  displayName, reset
                                                  password
  -----------------------------------------------------------------------

## 4. Quy tắc nghiệp vụ hiện tại

  ---------------------------------------------------------------------
  ID                                 Quy tắc
  ---------------------------------- ----------------------------------
  BRule-01                           Giao dịch có type income hoặc
                                     expense

  BRule-02                           Transaction title không được rỗng
                                     sau trim

  BRule-03                           Transaction amount phải lớn hơn 0

  BRule-04                           Form giao dịch yêu cầu category và
                                     wallet

  BRule-05                           Dashboard balance = tổng income −
                                     tổng expense

  BRule-06                           Wallet balance = initialBalance +
                                     income liên kết − expense liên kết

  BRule-07                           Budget được lưu theo category và
                                     month `YYYY-MM`

  BRule-08                           Budget spent tính expense cùng tên
                                     category và cùng tháng

  BRule-09                           Ngưỡng \>=80% tạo warning; \>=100%
                                     tạo danger notification

  BRule-10                           Category name không trùng trong
                                     cùng type; khác type có thể trùng

  BRule-11                           Wallet name không trùng không phân
                                     biệt hoa/thường

  BRule-12                           Budget trùng category + month bị
                                     chặn bởi kiểm tra hiện tại

  BRule-13                           Service truy vấn theo UID đang
                                     đăng nhập

  BRule-14                           Màn hình Wallet chặn xóa ví nếu có
                                     giao dịch liên kết

  BRule-15                           Category delete hiện chưa kiểm tra
                                     giao dịch/ngân sách tham chiếu
  ---------------------------------------------------------------------

## 5. Tiêu chí nghiệp vụ tương ứng với chức năng hiện có

Các tiêu chí dưới đây là mô tả kết quả cần quan sát khi kiểm thử; chưa
phải kết quả test đã thực hiện.

  ---------------------------------------------------------------------
  ID                                 Tiêu chí
  ---------------------------------- ----------------------------------
  AC-01                              Đăng nhập thành công thì ứng dụng
                                     điều hướng vào Dashboard

  AC-02                              Thêm giao dịch hợp lệ thì giao
                                     dịch xuất hiện trong danh sách

  AC-03                              Sửa/xóa giao dịch thì dữ liệu danh
                                     sách được cập nhật

  AC-04                              Số dư ví thay đổi theo giao dịch
                                     gắn với ví

  AC-05                              Budget hiển thị limit, spent và
                                     remaining theo category/month

  AC-06                              Budget tạo notification khi đạt
                                     ngưỡng 80% và 100%

  AC-07                              Statistics hiển thị tổng income,
                                     expense, net và expense theo
                                     category trong tháng

  AC-08                              Các service truy vấn dữ liệu dưới
                                     UID hiện tại; cần kiểm tra
                                     Security Rules để xác minh quyền
                                     truy cập backend
  ---------------------------------------------------------------------

## 6. Vấn đề / hạn chế đã nhận diện từ code

  -----------------------------------------------------------------------
  ID                      Vấn đề                  Ghi chú
  ----------------------- ----------------------- -----------------------
  ISSUE-01                Chưa xác minh Firestore Repo không có
                          rules đang deploy       `firestore.rules` trong
                                                  lần rà soát

  ISSUE-02                Budget duplicate check  Chưa đảm bảo chống thao
                          phía client             tác đồng thời

  ISSUE-03                Budget lưu category     Đổi tên category có thể
                          bằng tên                ảnh hưởng tính spent

  ISSUE-04                Category delete chưa    Có thể còn
                          kiểm tra tham chiếu     transaction/budget dùng
                                                  tên danh mục cũ

  ISSUE-05                Transaction update ghi  Có thể thay đổi thời
                          createdAt               điểm tạo ban đầu
                          serverTimestamp         

  ISSUE-06                Dashboard balance và    Dashboard không cộng
                          tổng wallet balance     initialBalance
                          khác công thức          

  ISSUE-07                Budget gửi type danger, Type cần thống nhất
                          Notifications screen    
                          nhận diện exceeded là   
                          màu đỏ                  

  ISSUE-08                Test hiện tại chưa kiểm Test chỉ expect object
                          thử UI/nghiệp vụ        MoneyMateApp không null
  -----------------------------------------------------------------------

## 7. Giả định / nội dung chưa xác minh

-   Nhu cầu sử dụng thực tế của người dùng chưa được khảo sát.
-   Mức độ dễ sử dụng chưa được usability test.
-   Firestore Security Rules đang deploy chưa được xác minh.
-   Hiệu năng và khả năng xử lý dữ liệu lớn chưa được đo.
-   Chưa có UAT hoặc sign-off được ghi nhận.

## 8. Traceability BRD -- module

  BR      Module
  ------- --------------------------
  BR-01   Authentication, Profile
  BR-02   Transactions
  BR-03   Categories, Transactions
  BR-04   Wallets, Transactions
  BR-05   Budgets, Notifications
  BR-06   Dashboard
  BR-07   Statistics
  BR-08   Budgets, Notifications
  BR-09   Profile

## 9. Ghi chú

BRD này mô tả phạm vi hiện tại của MoneyMate, không phải roadmap. Nếu bổ
sung tính năng mới, cần tạo yêu cầu riêng và ghi trạng thái "Chưa triển
khai" cho đến khi có trong ứng dụng.
