# MONEYMATE -- PHÂN TÍCH BÊN LIÊN QUAN

**Phiên bản:** 2.0\
**Trạng thái:** Bản nháp -- BA Portfolio\
**Cơ sở:** Phân tích ngược từ mã nguồn

> Đây là dự án portfolio do một cá nhân thực hiện. Các vai trò BA,
> Developer và Tester được mô phỏng để trình bày góc nhìn dự án; không
> hàm ý có một nhóm dự án thực tế hoặc đã tiến hành phỏng vấn/xác nhận
> yêu cầu.

## 1. Mục đích

Xác định các bên liên quan, nhu cầu và mức độ ảnh hưởng nhằm làm rõ góc
nhìn nghiệp vụ của MoneyMate.

## 2. Danh sách bên liên quan

  -----------------------------------------------------------------------
  Mã                Bên liên quan /   Tính chất         Nhu cầu / mối
                    vai trò                             quan tâm
  ----------------- ----------------- ----------------- -----------------
  ST-01             Chủ dự án / người Vai trò thực tế   Hoàn thành ứng
                    thực hiện         trong portfolio   dụng, mô tả đúng
                                                        phạm vi và tạo
                                                        sản phẩm minh
                                                        chứng năng lực

  ST-02             Người dùng cá     Nhóm người dùng   Ghi nhận thu chi
                    nhân mục tiêu     giả định          dễ dàng, xem số
                                                        dư, phân loại và
                                                        kiểm soát ngân
                                                        sách

  ST-03             BA                Vai trò mô phỏng  Làm rõ phạm vi,
                                      do người thực     yêu cầu, quy tắc
                                      hiện đảm nhiệm    nghiệp vụ và truy
                                                        vết

  ST-04             Developer         Vai trò mô phỏng  Yêu cầu rõ ràng,
                                      do người thực     dữ liệu nhất
                                      hiện đảm nhiệm    quán, xử lý lỗi
                                                        và luồng nghiệp
                                                        vụ khả thi

  ST-05             Tester            Vai trò mô phỏng  Yêu cầu có thể
                                      do người thực     kiểm thử, điều
                                      hiện đảm nhiệm    kiện đầu vào/đầu
                                                        ra và các trường
                                                        hợp ngoại lệ
  -----------------------------------------------------------------------

## 3. Nhu cầu người dùng mục tiêu

Các nhu cầu dưới đây là giả định từ chức năng đã xây dựng, chưa được xác
nhận qua phỏng vấn: - Tạo và quản lý giao dịch thu/chi. - Liên kết giao
dịch với ví và danh mục. - Theo dõi số dư ví. - Thiết lập ngân sách theo
danh mục/tháng. - Nhận cảnh báo khi gần hoặc vượt hạn mức. - Xem thống
kê theo tháng. - Bảo vệ dữ liệu cá nhân theo tài khoản.

## 4. Ma trận ảnh hưởng và quan tâm

  -----------------------------------------------------------------------
  Bên liên quan     Mức ảnh hưởng     Mức quan tâm      Cách tiếp cận đề
                                                        xuất
  ----------------- ----------------- ----------------- -----------------
  Chủ dự án         Cao               Cao               Theo dõi tiến độ,
                                                        phạm vi, chất
                                                        lượng và quyết
                                                        định ưu tiên

  Người dùng mục    Cao               Cao               Đề xuất phỏng
  tiêu                                                  vấn/khảo sát và
                                                        kiểm thử khả dụng
                                                        nếu có người dùng
                                                        thực

  BA (mô phỏng)     Cao               Cao               Duy trì tài liệu,
                                                        quy tắc nghiệp vụ
                                                        và truy vết

  Developer (mô     Cao               Cao               Đối chiếu yêu cầu
  phỏng)                                                với kiến trúc và
                                                        mã nguồn

  Tester (mô phỏng) Trung bình/Cao    Cao               Xây dựng test
                                                        scenario, test
                                                        case và ghi nhận
                                                        lỗi
  -----------------------------------------------------------------------

## 5. Kế hoạch giao tiếp đề xuất

  -----------------------------------------------------------------------
  Hoạt động               Mục đích                Tần suất / thời điểm
  ----------------------- ----------------------- -----------------------
  Rà soát yêu cầu         Xác nhận phạm vi và quy Trước khi triển khai
                          tắc                     từng phân hệ

  Rà soát tài liệu        Kiểm tra tính nhất quán Sau mỗi lần cập nhật
                          giữa Overview, BRD, FRD lớn

  Kiểm thử chức năng      Đối chiếu chức năng với Sau khi hoàn thành phân
                          yêu cầu                 hệ

  Thu thập phản hồi       Kiểm chứng giả định     Đề xuất thực hiện khi
                          người dùng              có người dùng thử

  Tổng kết lỗi            Theo dõi lỗi và mức độ  Trong giai đoạn kiểm
                          ảnh hưởng               thử
  -----------------------------------------------------------------------

## 6. Giả định và điểm cần xác minh

-   Người dùng mục tiêu được xác định theo giả định, chưa có persona
    được nghiên cứu thực tế.
-   Chưa có bằng chứng về phỏng vấn, khảo sát hoặc sign-off.
-   Các ưu tiên yêu cầu trong bộ tài liệu là ưu tiên đề xuất cho
    portfolio.
-   Nếu triển khai sản phẩm thực tế, cần xác minh nhu cầu, khả năng sử
    dụng, bảo mật và quy trình xử lý dữ liệu với người dùng/stakeholder
    phù hợp.

## 7. Kết luận

Phân tích stakeholder trong tài liệu này là bản mô phỏng có ghi rõ giới
hạn. Tài liệu giúp xác định góc nhìn cần cân nhắc và các hoạt động xác
minh tiếp theo, không thay thế stakeholder engagement thực tế.
