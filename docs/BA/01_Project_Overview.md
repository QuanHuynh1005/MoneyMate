# MoneyMate -- Tổng quan dự án

  Thuộc tính      Nội dung
  --------------- ------------------------------------------
  Tên ứng dụng    MoneyMate
  Tài liệu        Project Overview
  Phiên bản       1.0
  Trạng thái      Draft
  Ngày cập nhật   01/12/2026
  Nền tảng        Flutter mobile app
  Dịch vụ         Firebase Authentication, Cloud Firestore

## 1. Mục đích tài liệu

Tài liệu mô tả ứng dụng MoneyMate theo trạng thái hiện có trong source
code. Nội dung được lập bằng cách rà soát các màn hình, model và service
của ứng dụng đã xây dựng.

**Quy tắc ghi nhận:** Chỉ mô tả chức năng tìm thấy trong code. Những
chức năng chưa có được liệt kê riêng là chưa triển khai. Những nội dung
chưa kiểm tra được ghi là chưa xác minh.

## 2. Mô tả ứng dụng

MoneyMate là ứng dụng di động quản lý tài chính cá nhân. Người dùng có
thể ghi nhận giao dịch thu/chi, phân loại giao dịch, quản lý ví, tạo
ngân sách theo danh mục và tháng, xem thống kê, xem thông báo trong ứng
dụng và quản lý một số thông tin hồ sơ.

Ứng dụng dùng Flutter/Dart. Firebase Authentication được dùng cho tài
khoản; Cloud Firestore được dùng lưu dữ liệu nghiệp vụ.

## 3. Các module hiện có

  ---------------------------------------------------------------------
  Module                             Chức năng đã có trong ứng dụng
  ---------------------------------- ----------------------------------
  Authentication                     Đăng ký, đăng nhập, quên mật khẩu,
                                     đăng xuất

  Dashboard                          Hiển thị tổng thu, tổng chi, số dư
                                     thu trừ chi, tối đa 3 giao dịch
                                     gần đây, quick action

  Transactions                       Thêm, xem, sửa, xóa giao dịch; tìm
                                     kiếm và lọc

  Wallets                            Thêm, sửa, xóa ví; xem số dư ví

  Categories                         Xem, thêm, sửa tên, xóa danh mục
                                     thu/chi

  Budgets                            Thêm, sửa, xóa ngân sách theo danh
                                     mục chi và tháng; xem đã chi/còn
                                     lại; tạo thông báo theo ngưỡng

  Statistics                         Xem tổng thu, tổng chi, số dư ròng
                                     và chi tiêu theo danh mục theo
                                     tháng

  Notifications                      Xem thông báo trong app, đánh dấu
                                     đã đọc, đánh dấu tất cả đã đọc,
                                     xóa

  Profile                            Xem tên/email, sửa tên hiển thị,
                                     gửi email reset mật khẩu, đăng
                                     xuất, xem About
  ---------------------------------------------------------------------

## 4. Công nghệ và dữ liệu

-   Flutter / Dart
-   Firebase Authentication
-   Cloud Firestore
-   Firebase project: `moneymate-d18f2`
-   Android package: `com.example.moneymate`

Các service truy vấn dữ liệu theo UID hiện tại dưới cấu trúc
`users/{uid}/...`. Đây là hành vi trong code ứng dụng; quyền truy cập
thực tế còn phụ thuộc Firestore Security Rules. Rules đang triển khai
trên Firebase chưa được xác minh trong tài liệu này.

## 5. Quy tắc tính toán đang có

-   Dashboard: `Tổng thu - Tổng chi`.
-   Số dư ví: `Số dư ban đầu + Thu của ví - Chi của ví`.
-   Ngân sách: cộng giao dịch chi có cùng tên danh mục và cùng tháng.
-   Thống kê: tổng hợp giao dịch theo tháng được chọn.
-   Ngưỡng ngân sách: từ 80% tạo cảnh báo; từ 100% tạo thông báo vượt
    hạn mức.

## 6. Giới hạn đã ghi nhận từ code

-   Dashboard balance không cộng số dư ban đầu của ví.
-   Ngân sách liên kết danh mục bằng tên danh mục.
-   Xóa danh mục chưa kiểm tra tham chiếu đến giao dịch/ngân sách.
-   Cập nhật giao dịch có thể ghi lại `createdAt`.
-   Bộ test hiện tại chỉ kiểm tra `MoneyMateApp` không null, chưa kiểm
    tra UI hoặc nghiệp vụ.

## 7. Tài liệu liên quan

-   `02_Stakeholder_Analysis.md`
-   `03_BRD.md`
-   `04_FRD.md`

## 8. Lịch sử phiên bản

  -----------------------------------------------------------------------
  Version                 Ngày                    Nội dung
  ----------------------- ----------------------- -----------------------
  1.0                     01/12/2026              Tài liệu mô tả
                                                  MoneyMate theo source
                                                  code hiện tại

  -----------------------------------------------------------------------
