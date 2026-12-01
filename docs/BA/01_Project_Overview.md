# MONEYMATE -- TỔNG QUAN DỰ ÁN

**Tên dự án:** MoneyMate -- Ứng dụng quản lý tài chính cá nhân\
**Loại tài liệu:** Tổng quan dự án (Project Overview)\
**Phiên bản:** 2.0\
**Trạng thái:** Bản nháp -- Tài liệu BA Portfolio\
**Cơ sở:** Phân tích ngược từ mã nguồn hiện có, cập nhật đến 01/12/2026

> **Lưu ý về phương pháp:** Tài liệu được xây dựng sau khi ứng dụng đã
> được phát triển, thông qua việc kiểm tra mã nguồn. Các vấn đề nghiệp
> vụ, nhu cầu người dùng và mục tiêu dưới đây là phân tích/giả định của
> dự án portfolio, không phải kết quả phỏng vấn hoặc xác nhận từ người
> dùng thực tế.

## 1. Giới thiệu

MoneyMate là ứng dụng di động hỗ trợ cá nhân ghi nhận và theo dõi thu
nhập, chi tiêu, ví tiền, danh mục, ngân sách và tình hình tài chính theo
tháng. Ứng dụng sử dụng Flutter và các dịch vụ Firebase.

## 2. Bối cảnh và vấn đề nghiệp vụ

Các vấn đề được giả định trong bối cảnh dự án: - Dữ liệu thu chi có thể
được ghi chép rời rạc, khó tổng hợp. - Người dùng cần xem tổng thu, tổng
chi và thu chi ròng theo tháng. - Người dùng cần phân loại khoản chi để
hiểu cơ cấu chi tiêu. - Người dùng cần theo dõi chi tiêu so với ngân
sách đã đặt. - Việc tra cứu giao dịch cũ có thể mất thời gian nếu thiếu
chức năng tìm kiếm/lọc.

Các vấn đề này là cơ sở thiết kế dự án, chưa được xác nhận qua nghiên
cứu người dùng.

## 3. Mục tiêu dự án

-   Cung cấp nơi tập trung để quản lý dữ liệu tài chính cá nhân.
-   Hỗ trợ thêm, xem, sửa, xóa giao dịch thu nhập và chi tiêu.
-   Hỗ trợ quản lý nhiều ví và số dư ví.
-   Hỗ trợ danh mục thu/chi và ngân sách theo tháng.
-   Cung cấp tổng quan và thống kê thu chi theo tháng.
-   Minh họa quy trình phân tích nghiệp vụ trong một dự án BA portfolio.

## 4. Phạm vi

### 4.1. Trong phạm vi

-   Đăng ký, đăng nhập, đăng xuất, gửi email đặt lại mật khẩu.
-   Dashboard tổng quan và giao dịch gần đây.
-   Quản lý giao dịch: thêm, xem, sửa, xóa, tìm kiếm, lọc và tổng hợp.
-   Quản lý ví: thêm, xem, sửa, xóa; tính số dư dựa trên số dư ban đầu
    và giao dịch liên kết.
-   Quản lý danh mục thu/chi.
-   Quản lý ngân sách theo danh mục và tháng.
-   Thống kê thu chi theo tháng và theo danh mục chi.
-   Thông báo trong ứng dụng, chủ yếu cảnh báo ngân sách.
-   Hồ sơ: xem email/tên, sửa tên, gửi email đặt lại mật khẩu, đăng
    xuất.

### 4.2. Ngoài phạm vi phiên bản hiện tại

-   Tự động đồng bộ giao dịch ngân hàng.
-   Chuyển tiền hoặc thanh toán trực tuyến.
-   Quản lý đầu tư chuyên sâu.
-   Quản lý tài chính nhóm/doanh nghiệp.
-   Chia sẻ ví giữa nhiều người.
-   Tư vấn tài chính bằng AI.
-   Thông báo đẩy của hệ điều hành.
-   Xuất báo cáo tài chính.

## 5. Người dùng mục tiêu

Nhóm người dùng mục tiêu được giả định: - Sinh viên cần theo dõi tiền
sinh hoạt. - Người đi làm cần quản lý thu nhập và chi tiêu. - Cá nhân
muốn ghi nhận giao dịch và kiểm soát ngân sách.

Chân dung người dùng cần được kiểm chứng nếu dự án được phát triển theo
hướng sản phẩm thực tế.

## 6. Các phân hệ

  -----------------------------------------------------------------------
  Phân hệ                             Mô tả
  ----------------------------------- -----------------------------------
  Xác thực                            Đăng ký, đăng nhập, đặt lại mật
                                      khẩu, đăng xuất

  Dashboard                           Tổng thu/chi, số dư thu chi, giao
                                      dịch gần đây, thao tác nhanh

  Giao dịch                           CRUD, tìm kiếm, lọc, tổng hợp

  Ví                                  Quản lý ví và tính số dư

  Danh mục                            Quản lý danh mục thu và chi

  Ngân sách                           Hạn mức theo danh mục và tháng,
                                      theo dõi mức sử dụng

  Thống kê                            Tổng thu, tổng chi, thu chi ròng,
                                      chi theo danh mục

  Thông báo                           Danh sách, đọc, đọc tất cả, xóa

  Hồ sơ                               Xem/sửa tên, đặt lại mật khẩu, đăng
                                      xuất
  -----------------------------------------------------------------------

## 7. Công nghệ và dữ liệu

-   Ứng dụng: Flutter / Dart.
-   Xác thực: Firebase Authentication.
-   Lưu trữ dữ liệu: Cloud Firestore.
-   Dữ liệu được truy cập theo cấu trúc người dùng `users/{uid}/...`
    trong các service.
-   Cấu hình FlutterFire hiện xác nhận dự án `moneymate-d18f2`, nền tảng
    Android và Web.

**Chưa xác minh:** Firestore Security Rules đang triển khai trên
Firebase Console. Không tìm thấy file `firestore.rules` trong thư mục dự
án được kiểm tra.

## 8. Các giới hạn đã biết

-   Dashboard tính số dư bằng tổng thu trừ tổng chi, không cộng số dư
    ban đầu của ví.
-   Số dư ví tính số dư ban đầu cộng giao dịch được liên kết với ví.
-   Ngân sách đối chiếu theo tên danh mục và tháng, không theo ID danh
    mục.
-   Xóa danh mục chưa kiểm tra giao dịch/ngân sách đang tham chiếu.
-   Thông báo ngân sách được kiểm tra khi màn hình ngân sách nhận dữ
    liệu thay đổi; không phải tiến trình nền.
-   Quyền truy cập dữ liệu trên Firestore chưa được xác minh từ rules
    đang triển khai.

## 9. Tài liệu liên quan

-   `02_Stakeholder_Analysis.md`: Phân tích bên liên quan.
-   `03_BRD.md`: Tài liệu yêu cầu nghiệp vụ.
-   `04_FRD.md`: Tài liệu yêu cầu chức năng.

## 10. Kết luận

MoneyMate là dự án ứng dụng quản lý tài chính cá nhân được phân tích
theo hiện trạng mã nguồn. Bộ tài liệu BA này nhằm mô tả rõ phạm vi, yêu
cầu và giới hạn hiện có, đồng thời thể hiện năng lực phân tích nghiệp vụ
trong portfolio.
