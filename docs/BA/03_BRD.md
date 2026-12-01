# MONEYMATE -- TÀI LIỆU YÊU CẦU NGHIỆP VỤ (BRD)

**Phiên bản:** 2.0\
**Trạng thái:** Bản nháp -- BA Portfolio\
**Cơ sở:** Phân tích ngược từ mã nguồn hiện có, cập nhật 01/12/2026

> Tài liệu mô tả yêu cầu nghiệp vụ được suy ra từ sản phẩm đã xây dựng.
> Các vấn đề, mục tiêu và ưu tiên chưa được stakeholder thực tế xác
> nhận.

## 1. Mục đích

Mô tả nhu cầu nghiệp vụ, phạm vi, yêu cầu cấp nghiệp vụ, quy tắc, tiêu
chí chấp nhận và mối liên hệ giữa các yêu cầu của MoneyMate.

## 2. Bối cảnh và vấn đề

  Mã      Vấn đề nghiệp vụ giả định
  ------- ----------------------------------------------------
  PB-01   Khó tập trung và quản lý các giao dịch thu/chi
  PB-02   Thiếu tổng quan thu nhập, chi tiêu và thu chi ròng
  PB-03   Khó phân loại và phân tích cơ cấu chi tiêu
  PB-04   Khó theo dõi mức chi so với ngân sách
  PB-05   Cần tra cứu giao dịch theo nội dung và điều kiện

## 3. Mục tiêu nghiệp vụ

  Mã      Mục tiêu
  ------- --------------------------------------------------------
  BO-01   Tập trung dữ liệu tài chính cá nhân trong một ứng dụng
  BO-02   Hỗ trợ ghi nhận và quản lý giao dịch
  BO-03   Quản lý ví và số dư theo giao dịch liên kết
  BO-04   Phân loại thu/chi bằng danh mục
  BO-05   Theo dõi hạn mức ngân sách theo tháng
  BO-06   Cung cấp tổng quan và thống kê thu chi
  BO-07   Thể hiện quy trình phân tích nghiệp vụ trong portfolio

## 4. Phạm vi

### 4.1. Trong phạm vi

Xác thực tài khoản; dashboard; giao dịch; ví; danh mục; ngân sách; thống
kê theo tháng; thông báo trong ứng dụng; hồ sơ người dùng.

### 4.2. Ngoài phạm vi

Đồng bộ ngân hàng, chuyển tiền/thanh toán, quản lý đầu tư chuyên sâu,
tài chính nhóm/doanh nghiệp, chatbot AI, thông báo đẩy hệ điều hành và
xuất báo cáo.

## 5. Yêu cầu nghiệp vụ

Mức ưu tiên dưới đây là đề xuất phục vụ portfolio, chưa được stakeholder
phê duyệt.

  -----------------------------------------------------------------------
  Mã                Yêu cầu nghiệp vụ Ưu tiên đề xuất   Phân hệ
  ----------------- ----------------- ----------------- -----------------
  BR-01             Người dùng có thể Cao               Xác thực
                    đăng ký và truy                     
                    cập tài khoản cá                    
                    nhân                                

  BR-02             Người dùng có thể Cao               Giao dịch
                    ghi nhận và quản                    
                    lý giao dịch                        
                    thu/chi                             

  BR-03             Người dùng có thể Cao               Ví
                    quản lý các ví và                   
                    theo dõi số dư ví                   

  BR-04             Người dùng có thể Cao               Danh mục
                    quản lý danh mục                    
                    thu/chi                             

  BR-05             Người dùng có thể Cao               Ngân sách
                    đặt và theo dõi                     
                    ngân sách theo                      
                    danh mục/tháng                      

  BR-06             Người dùng có thể Cao               Dashboard
                    xem tổng quan                       
                    tình hình thu chi                   

  BR-07             Người dùng có thể Trung bình        Thống kê
                    xem thống kê tài                    
                    chính theo tháng                    

  BR-08             Người dùng có thể Trung bình        Thông báo
                    nhận và quản lý                     
                    thông báo trong                     
                    ứng dụng                            

  BR-09             Người dùng có thể Trung bình        Hồ sơ
                    xem và cập nhật                     
                    một số thông tin                    
                    hồ sơ                               

  BR-10             Dữ liệu của người Cao -- yêu cầu    Bảo mật
                    dùng cần được     cần xác minh      
                    truy cập theo tài                   
                    khoản phù hợp                       
  -----------------------------------------------------------------------

## 6. Quy tắc nghiệp vụ

  -----------------------------------------------------------------------
  Mã                                  Quy tắc
  ----------------------------------- -----------------------------------
  BR-R01                              Giao dịch phải thuộc loại thu nhập
                                      hoặc chi tiêu

  BR-R02                              Số tiền giao dịch phải lớn hơn 0

  BR-R03                              Giao dịch phải có tiêu đề, danh mục
                                      và ví theo kiểm tra giao diện hiện
                                      tại

  BR-R04                              Danh mục được chọn phải phù hợp với
                                      loại giao dịch

  BR-R05                              Số dư ví = số dư ban đầu + thu nhập
                                      liên kết − chi tiêu liên kết

  BR-R06                              Dashboard tính số dư thu chi = tổng
                                      thu − tổng chi, không cộng số dư
                                      ban đầu của ví

  BR-R07                              Ngân sách áp dụng cho danh mục chi
                                      tiêu và tháng `YYYY-MM`

  BR-R08                              Chi tiêu ngân sách được cộng theo
                                      tên danh mục và tháng của giao dịch

  BR-R09                              Cảnh báo ngân sách từ 80%; thông
                                      báo mức vượt từ 100%

  BR-R10                              Dữ liệu service được truy vấn trong
                                      nhánh `users/{uid}`; rules đang
                                      triển khai chưa được xác minh
  -----------------------------------------------------------------------

## 7. Tiêu chí chấp nhận nghiệp vụ

  -----------------------------------------------------------------------
  Mã                                  Tiêu chí
  ----------------------------------- -----------------------------------
  BAC-01                              Người dùng có thể đăng ký/đăng nhập
                                      bằng email và mật khẩu hợp lệ

  BAC-02                              Giao dịch hợp lệ được lưu và xuất
                                      hiện trong danh sách

  BAC-03                              Giao dịch có thể tìm kiếm và lọc
                                      theo các điều kiện được hỗ trợ

  BAC-04                              Số dư ví phản ánh số dư ban đầu và
                                      giao dịch liên kết

  BAC-05                              Ngân sách hiển thị số đã chi, hạn
                                      mức và số còn/vượt

  BAC-06                              Thống kê hiển thị tổng thu, tổng
                                      chi, thu chi ròng của tháng chọn

  BAC-07                              Người dùng có thể đánh dấu và xóa
                                      thông báo

  BAC-08                              Hồ sơ hiển thị thông tin Firebase
                                      Auth và cho phép sửa tên
  -----------------------------------------------------------------------

## 8. Giả định

-   Người dùng tự nhập giao dịch.
-   Người dùng có kết nối Internet khi sử dụng chức năng Firebase.
-   Dữ liệu nhập vào là cơ sở tính toán.
-   Mỗi tài khoản quản lý dữ liệu riêng.
-   Nhóm người dùng mục tiêu và vấn đề nghiệp vụ là giả định cần kiểm
    chứng.

## 9. Ràng buộc và phụ thuộc

-   Flutter/Dart cho ứng dụng.
-   Firebase Authentication cho xác thực.
-   Cloud Firestore cho lưu trữ.
-   Các chức năng dữ liệu phụ thuộc vào đăng nhập và kết nối Firebase.
-   Bảo mật thực tế phụ thuộc vào Firestore Security Rules; rules triển
    khai chưa được kiểm tra.

## 10. Rủi ro và vấn đề

  -----------------------------------------------------------------------
  Mã                      Rủi ro / vấn đề         Tác động
  ----------------------- ----------------------- -----------------------
  OI-01                   Chưa xác minh Firestore Có thể ảnh hưởng quyền
                          Security Rules đang     riêng tư dữ liệu
                          triển khai              

  OI-02                   Xóa danh mục chưa kiểm  Dữ liệu lịch sử hoặc
                          tra giao dịch/ngân sách tính ngân sách có thể
                          tham chiếu              không nhất quán

  OI-03                   Ngân sách lưu tên danh  Đổi tên danh mục có thể
                          mục thay vì ID          làm sai đối chiếu

  OI-04                   Cập nhật giao dịch có   Thời điểm tạo ban đầu
                          thể ghi lại `createdAt` có thể bị thay đổi

  OI-05                   Loại thông báo `danger` Mức hiển thị cảnh báo
                          không được UI nhận diện có thể không đúng màu
                          như `exceeded`          

  OI-06                   Kiểm tra trùng ngân     Có thể phát sinh trùng
                          sách thực hiện phía     trong thao tác đồng
                          client                  thời

  OI-07                   Widget test hiện chỉ    Chưa chứng minh các
                          kiểm tra object được    luồng UI hoạt động
                          tạo                     
  -----------------------------------------------------------------------

## 11. Truy vết yêu cầu

  -----------------------------------------------------------------------
  Yêu cầu nghiệp vụ                   Yêu cầu chức năng liên quan
  ----------------------------------- -----------------------------------
  BR-01                               FR-AUTH-01 đến FR-AUTH-04

  BR-02                               FR-TRANS-01 đến FR-TRANS-09

  BR-03                               FR-WALLET-01 đến FR-WALLET-05

  BR-04                               FR-CAT-01 đến FR-CAT-04

  BR-05                               FR-BUD-01 đến FR-BUD-06

  BR-06                               FR-DASH-01

  BR-07                               FR-STAT-01 đến FR-STAT-04

  BR-08                               FR-NOTI-01 đến FR-NOTI-05

  BR-09                               FR-PRO-01 đến FR-PRO-05

  BR-10                               Yêu cầu bảo mật cần xác minh; chưa
                                      có FR/rules triển khai được xác
                                      nhận
  -----------------------------------------------------------------------

## 12. Kết luận

BRD này mô tả yêu cầu nghiệp vụ của MoneyMate theo hiện trạng mã nguồn
và các giả định được đánh dấu. Các yêu cầu bảo mật, nhu cầu người dùng
và tiêu chí nghiệm thu cần được xác minh nếu dự án chuyển sang sản phẩm
thực tế.
