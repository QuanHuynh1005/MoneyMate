# MoneyMate -- Stakeholder Analysis

  Thuộc tính      Nội dung
  --------------- ----------------------
  Tài liệu        Stakeholder Analysis
  Phiên bản       1.0
  Trạng thái      Draft
  Ngày cập nhật   01/12/2026

## 1. Phạm vi phân tích

MoneyMate là dự án ứng dụng cá nhân. Phần phân tích dưới đây xác định
các vai trò liên quan đến việc xây dựng, sử dụng và vận hành ứng dụng.
Đây không phải kết quả phỏng vấn stakeholder; chưa có biên bản phỏng vấn
hoặc xác nhận yêu cầu từ người dùng bên ngoài.

## 2. Stakeholder

  -----------------------------------------------------------------------
  ID                Vai trò           Liên quan đến     Nhu cầu / mối
                                      MoneyMate         quan tâm
  ----------------- ----------------- ----------------- -----------------
  ST-01             Người thực hiện   Phân tích, phát   Nắm rõ phạm vi,
                    dự án             triển và hoàn     hành vi hiện tại
                                      thiện ứng dụng    và các điểm cần
                                                        cải thiện

  ST-02             Người dùng ứng    Sử dụng các chức  Ghi nhận thu/chi,
                    dụng              năng tài chính cá quản lý ví/danh
                                      nhân              mục/ngân sách,
                                                        xem tổng hợp

  ST-03             Firebase services Xác thực và lưu   Cấu hình dịch vụ,
                                      trữ dữ liệu       truy cập dữ liệu
                                                        đúng tài khoản

  ST-04             Người xem         Đánh giá dự án và Tài liệu rõ ràng,
                    portfolio / nhà   tài liệu          có căn cứ từ ứng
                    tuyển dụng                          dụng và phân biệt
                                                        chức năng hiện
                                                        có/chưa có
  -----------------------------------------------------------------------

## 3. Vai trò và giới hạn

-   ST-01 là người thực hiện dự án; các vai trò BA/Developer/Tester có
    thể do cùng một người đảm nhiệm trong dự án portfolio.
-   ST-02 là nhóm người dùng mục tiêu theo chức năng ứng dụng; chưa có
    dữ liệu khảo sát hoặc xác nhận usability.
-   ST-03 là phụ thuộc kỹ thuật, không phải stakeholder nghiệp vụ trực
    tiếp.
-   ST-04 là đối tượng đọc tài liệu portfolio, không tham gia vận hành
    ứng dụng.

## 4. Mối quan tâm theo stakeholder

### ST-02 -- Người dùng ứng dụng

Các màn hình hiện có phục vụ ghi nhận giao dịch, theo dõi ví, danh mục,
ngân sách, thống kê và hồ sơ. Những nhu cầu cụ thể ngoài các chức năng
này chưa được xác minh.

### ST-03 -- Firebase

Ứng dụng sử dụng Firebase Authentication và Cloud Firestore. Các service
lấy UID người dùng hiện tại để truy vấn dữ liệu. Firestore Security
Rules đang deploy chưa được xác minh, vì vậy không kết luận dữ liệu đã
được bảo vệ đầy đủ chỉ dựa trên query trong client.

### ST-04 -- Người đánh giá portfolio

Tài liệu cần mô tả đúng ứng dụng, có mã yêu cầu và traceability, đồng
thời nêu các giới hạn đã biết. Không ghi nhận việc stakeholder đã review
hoặc sign-off nếu chưa thực hiện.

## 5. Kế hoạch xác minh stakeholder (đề xuất, chưa thực hiện)

  -----------------------------------------------------------------------
  Hoạt động               Mục đích                Trạng thái
  ----------------------- ----------------------- -----------------------
  Cho người dùng thử tạo  Kiểm tra luồng nhập     Chưa thực hiện
  giao dịch               liệu                    

  Cho người dùng thử tạo  Kiểm tra cách hiểu hạn  Chưa thực hiện
  ngân sách               mức/ngưỡng              

  Thu thập phản hồi về    Kiểm tra cách hiểu số   Chưa thực hiện
  Dashboard               dư                      

  Xác minh Firebase       Kiểm tra quyền truy cập Chưa thực hiện trong
  Security Rules          dữ liệu                 tài liệu này
  -----------------------------------------------------------------------

## 6. Kết luận

Stakeholder được xác định theo vai trò có liên quan đến ứng dụng và
portfolio. Chưa có bằng chứng về phỏng vấn, khảo sát, workshop hoặc
sign-off; do đó không ghi các hoạt động đó là đã hoàn thành.
