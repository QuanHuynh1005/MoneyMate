# MONEYMATE -- TÀI LIỆU YÊU CẦU CHỨC NĂNG (FRD)

**Phiên bản:** 2.0\
**Trạng thái:** Bản nháp -- BA Portfolio\
**Ngày cập nhật:** 01/12/2026\
**Cơ sở:** Kiểm tra mã nguồn Flutter, model và service

> Đây là tài liệu mô tả ngược chức năng đã triển khai. Không khẳng định
> đã có stakeholder sign-off, UAT hoặc kiểm thử đầy đủ.

## 1. Mục đích và phạm vi

FRD mô tả hành vi chức năng, dữ liệu đầu vào, kiểm tra, kết quả và giới
hạn của MoneyMate. Các chức năng được nhóm theo phân hệ.

## 2. Tác nhân

-   **Khách (Guest):** Người chưa đăng nhập; có thể vào các màn hình xác
    thực.
-   **Người dùng đã đăng nhập:** Có thể truy cập các chức năng tài chính
    và hồ sơ.
-   **Firebase Authentication / Cloud Firestore:** Dịch vụ bên ngoài
    phục vụ xác thực và dữ liệu.

## 3. Yêu cầu chức năng

### 3.1. Xác thực

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả / kiểm tra
  ----------------------- ----------------------- -----------------------
  FR-AUTH-01              Đăng ký                 Nhập tên, email, mật
                                                  khẩu, xác nhận mật
                                                  khẩu. Tên không rỗng;
                                                  email theo biểu thức
                                                  kiểm tra định dạng; mật
                                                  khẩu tối thiểu 6 ký tự;
                                                  xác nhận phải trùng.
                                                  Tạo tài khoản Firebase
                                                  Auth và cập nhật
                                                  display name.

  FR-AUTH-02              Đăng nhập               Email và mật khẩu bắt
                                                  buộc; kiểm tra định
                                                  dạng email; đăng nhập
                                                  Firebase Auth. Hiển thị
                                                  thông báo lỗi theo lỗi
                                                  xác thực phổ biến.

  FR-AUTH-03              Đặt lại mật khẩu        Nhập email hợp lệ; gửi
                                                  email đặt lại mật khẩu.
                                                  Thông báo thành công có
                                                  nội dung chung để không
                                                  tiết lộ email có tài
                                                  khoản hay không.

  FR-AUTH-04              Đăng xuất               Yêu cầu xác nhận ở màn
                                                  hình hồ sơ; sign out
                                                  Firebase. AuthWrapper
                                                  chuyển về màn hình đăng
                                                  nhập khi trạng thái xác
                                                  thực thay đổi.
  -----------------------------------------------------------------------

### 3.2. Dashboard

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả
  ----------------------- ----------------------- -----------------------
  FR-DASH-01              Tổng quan               Hiển thị tổng thu, tổng
                                                  chi, số dư thu chi (thu
                                                  − chi), tối đa 3 giao
                                                  dịch gần đây, lời chào
                                                  theo display name và
                                                  các thao tác nhanh thêm
                                                  thu/chi, mở thống kê.
                                                  Hiển thị số thông báo
                                                  chưa đọc; số lớn có thể
                                                  hiện `99+`.

  -----------------------------------------------------------------------

**Lưu ý:** Số dư trên Dashboard không bao gồm số dư ban đầu của ví.

### 3.3. Giao dịch

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả / kiểm tra
  ----------------------- ----------------------- -----------------------
  FR-TRANS-01             Thêm giao dịch          Nhập loại thu/chi, tiêu
                                                  đề, số tiền, danh mục,
                                                  ví, ngày và ghi chú tùy
                                                  chọn. Tiêu đề không
                                                  rỗng; số tiền \> 0;
                                                  phải chọn danh mục và
                                                  ví.

  FR-TRANS-02             Xem danh sách           Hiển thị giao dịch theo
                                                  ngày giảm dần; có
                                                  loading, lỗi và trạng
                                                  thái chưa có dữ liệu.

  FR-TRANS-03             Chỉnh sửa               Mở form với dữ liệu
                                                  hiện tại; cập nhật các
                                                  trường; áp dụng kiểm
                                                  tra tương tự thêm mới.

  FR-TRANS-04             Xóa                     Yêu cầu xác nhận trước
                                                  khi xóa giao dịch; hiển
                                                  thị kết quả thành
                                                  công/lỗi.

  FR-TRANS-05             Tìm kiếm                Tìm theo tiêu đề, ghi
                                                  chú hoặc tên danh mục;
                                                  không phân biệt
                                                  hoa/thường; thực hiện
                                                  khi nhấn Search hoặc
                                                  submit bàn phím.

  FR-TRANS-06             Lọc                     Lọc theo loại, danh mục
                                                  và khoảng ngày; các
                                                  điều kiện được kết hợp
                                                  đồng thời.

  FR-TRANS-07             Xóa bộ lọc              Đặt lại từ khóa, loại,
                                                  danh mục và khoảng ngày
                                                  về mặc định.

  FR-TRANS-08             Tổng hợp                Hiển thị tổng thu và
                                                  tổng chi của toàn bộ
                                                  giao dịch, không phụ
                                                  thuộc danh sách đang
                                                  lọc.

  FR-TRANS-09             Trạng thái              Hiển thị số kết quả,
                                                  trạng thái không có
                                                  giao dịch và không có
                                                  kết quả phù hợp.
  -----------------------------------------------------------------------

**Kiểm tra bổ sung:** Loại giao dịch chỉ là `income` hoặc `expense`;
ngày chọn trong khoảng năm 2000--2100. Khi đổi loại, danh mục được lọc
theo loại tương ứng.

### 3.4. Ví

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả / kiểm tra
  ----------------------- ----------------------- -----------------------
  FR-WALLET-01            Xem ví                  Hiển thị danh sách ví,
                                                  số lượng, tổng số dư và
                                                  trạng thái
                                                  rỗng/loading/error.

  FR-WALLET-02            Thêm ví                 Tên bắt buộc; số dư ban
                                                  đầu ≥ 0; loại ví thuộc
                                                  cash, bank, e_wallet,
                                                  other; tên không trùng
                                                  (không phân biệt
                                                  hoa/thường).

  FR-WALLET-03            Sửa ví                  Cho phép sửa tên, loại,
                                                  số dư ban đầu và màu;
                                                  áp dụng kiểm tra thêm
                                                  ví.

  FR-WALLET-04            Xóa ví                  Màn hình chặn xóa nếu
                                                  còn giao dịch liên kết;
                                                  nếu không có thì cho
                                                  xóa sau xác nhận.

  FR-WALLET-05            Tính số dư              Số dư ví = số dư ban
                                                  đầu + tổng thu liên kết
                                                  − tổng chi liên kết.
                                                  Giao dịch liên kết qua
                                                  walletId.
  -----------------------------------------------------------------------

Giao diện hiện dùng biểu tượng ví mặc định; model có trường icon nhưng
không thấy thao tác chọn icon trong form.

### 3.5. Danh mục

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả / kiểm tra
  ----------------------- ----------------------- -----------------------
  FR-CAT-01               Xem và lọc              Hiển thị danh mục theo
                                                  tab thu nhập/chi tiêu;
                                                  danh sách sắp xếp theo
                                                  tên.

  FR-CAT-02               Thêm                    Tên không rỗng, tối đa
                                                  30 ký tự tại giao diện;
                                                  loại là income hoặc
                                                  expense; không trùng
                                                  tên trong cùng loại
                                                  (không phân biệt
                                                  hoa/thường).

  FR-CAT-03               Sửa                     Cho phép sửa tên; giữ
                                                  nguyên loại danh mục;
                                                  kiểm tra trùng tên cùng
                                                  loại.

  FR-CAT-04               Xóa                     Yêu cầu xác nhận rồi
                                                  xóa. Hiện chưa kiểm tra
                                                  danh mục có đang được
                                                  giao dịch/ngân sách
                                                  tham chiếu hay không.
  -----------------------------------------------------------------------

Giao diện hiện chưa cho chọn icon/màu danh mục dù model lưu các trường
này.

### 3.6. Ngân sách

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả / kiểm tra
  ----------------------- ----------------------- -----------------------
  FR-BUD-01               Xem ngân sách           Hiển thị danh sách ngân
                                                  sách theo tháng/danh
                                                  mục; có trạng thái
                                                  rỗng/loading/error.

  FR-BUD-02               Tạo ngân sách           Chọn danh mục chi tiêu,
                                                  hạn mức \> 0, tháng áp
                                                  dụng; mặc định tháng
                                                  hiện tại.

  FR-BUD-03               Sửa ngân sách           Cho phép thay danh mục,
                                                  hạn mức và tháng; kiểm
                                                  tra dữ liệu hợp lệ.

  FR-BUD-04               Xóa ngân sách           Yêu cầu xác nhận rồi
                                                  xóa.

  FR-BUD-05               Tính mức sử dụng        Cộng giao dịch expense
                                                  có cùng tên danh mục và
                                                  tháng `YYYY-MM`; còn
                                                  lại = hạn mức − đã chi;
                                                  thanh tiến độ giới hạn
                                                  hiển thị 0--100%.

  FR-BUD-06               Cảnh báo                Từ 80% tạo cảnh báo
                                                  `warning`; từ 100% tạo
                                                  thông báo `danger`.
                                                  Dùng ID cố định để
                                                  tránh tạo lặp. Việc
                                                  kiểm tra diễn ra khi
                                                  màn hình ngân sách nhận
                                                  dữ liệu, không chạy
                                                  nền.
  -----------------------------------------------------------------------

**Quy tắc:** Hạn mức \> 0; tháng theo định dạng `YYYY-MM`; chỉ chọn danh
mục chi tiêu; kiểm tra trùng danh mục + tháng ở phía client/service.

### 3.7. Thống kê

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả
  ----------------------- ----------------------- -----------------------
  FR-STAT-01              Chọn tháng              Mặc định tháng hiện
                                                  tại; chuyển tháng
                                                  trước/sau bằng mũi tên.

  FR-STAT-02              Tổng thu/chi/ròng       Tính từ giao dịch thuộc
                                                  tháng được chọn; thu
                                                  chi ròng = thu − chi.

  FR-STAT-03              Chi theo danh mục       Tổng hợp giao dịch chi
                                                  theo danh mục, sắp xếp
                                                  giảm dần; hiển thị số
                                                  tiền và tỷ lệ trên tổng
                                                  chi.

  FR-STAT-04              So sánh thu chi         Hiển thị thanh thu và
                                                  chi; giá trị lớn nhất
                                                  trong hai loại được
                                                  chuẩn hóa thành 100%.
  -----------------------------------------------------------------------

Chưa có lọc theo ví, chọn khoảng ngày tùy ý, so sánh tháng trước hoặc
xuất báo cáo.

### 3.8. Thông báo

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả
  ----------------------- ----------------------- -----------------------
  FR-NOTI-01              Xem thông báo           Hiển thị theo thời gian
                                                  tạo giảm dần; trạng
                                                  thái
                                                  loading/error/empty.

  FR-NOTI-02              Đánh dấu đã đọc         Nhấn thông báo chưa đọc
                                                  sẽ cập nhật
                                                  isRead=true.

  FR-NOTI-03              Đọc tất cả              Cập nhật tất cả thông
                                                  báo chưa đọc thành đã
                                                  đọc.

  FR-NOTI-04              Xóa                     Vuốt sang trái để xóa;
                                                  không có xác nhận
                                                  riêng.

  FR-NOTI-05              Số chưa đọc             Dashboard hiển thị số
                                                  thông báo chưa đọc; có
                                                  thể rút gọn thành
                                                  `99+`.
  -----------------------------------------------------------------------

Thông báo là thông báo trong ứng dụng, không phải push notification của
Android/iOS.

### 3.9. Hồ sơ

  -----------------------------------------------------------------------
  Mã                      Chức năng               Mô tả
  ----------------------- ----------------------- -----------------------
  FR-PRO-01               Xem hồ sơ               Hiển thị display name
                                                  và email từ Firebase
                                                  Auth; dùng giá trị thay
                                                  thế nếu thiếu.

  FR-PRO-02               Sửa tên                 Tên không rỗng, tối đa
                                                  40 ký tự; cập nhật
                                                  Firebase displayName.

  FR-PRO-03               Đặt lại mật khẩu        Gửi email reset
                                                  password tới email tài
                                                  khoản hiện tại.

  FR-PRO-04               Đăng xuất               Xác nhận trước khi sign
                                                  out.

  FR-PRO-05               Giới thiệu              Hiển thị thông tin tĩnh
                                                  về MoneyMate.
  -----------------------------------------------------------------------

Chưa thấy chức năng đổi email, xóa tài khoản hoặc tải ảnh đại diện.

## 4. Mô hình dữ liệu khái quát

  -----------------------------------------------------------------------
  Thực thể                            Thuộc tính chính
  ----------------------------------- -----------------------------------
  Giao dịch                           id, title, amount, type, category,
                                      note, date, walletId, createdAt

  Ví                                  id, name, type, initialBalance,
                                      iconCodePoint, colorValue,
                                      createdAt

  Danh mục                            id, name, type, iconCodePoint,
                                      colorValue, createdAt

  Ngân sách                           id, category, limitAmount, month,
                                      createdAt

  Thông báo                           id, title, message, type, budgetId,
                                      isRead, createdAt
  -----------------------------------------------------------------------

Các service truy cập dữ liệu theo `users/{uid}/<collection>`. Cấu trúc
này thể hiện cách truy vấn phía ứng dụng, không tự chứng minh Security
Rules đã được cấu hình an toàn.

## 5. Yêu cầu phi chức năng

Các yêu cầu dưới đây là mục tiêu đề xuất, chưa có số đo hiệu năng hoặc
kiểm thử chứng minh:

-   **NFR-01 -- Khả dụng:** Giao diện cần có trạng thái tải, lỗi và dữ
    liệu rỗng phù hợp.
-   **NFR-02 -- Tính dễ sử dụng:** Form cần hiển thị nhãn, kiểm tra đầu
    vào và thông báo lỗi dễ hiểu.
-   **NFR-03 -- Tính toàn vẹn dữ liệu:** Dữ liệu giao dịch, ví, danh mục
    và ngân sách cần được liên kết nhất quán.
-   **NFR-04 -- Bảo mật:** Cần xác minh Firestore Security Rules để giới
    hạn dữ liệu theo UID; hiện chưa kiểm tra được rules triển khai.
-   **NFR-05 -- Khả năng tương thích:** Ứng dụng được xây dựng bằng
    Flutter; danh sách thiết bị/phiên bản hỗ trợ cần kiểm thử thực tế.
-   **NFR-06 -- Khả năng bảo trì:** Mã nguồn phân chia model, service và
    screen theo chức năng.

## 6. Trạng thái UI và xử lý lỗi

Các màn hình stream dữ liệu có xử lý loading/error và một số trạng thái
rỗng. Các thao tác thêm/sửa/xóa thường hiển thị snackbar thành công hoặc
lỗi. Đây là mô tả từ code, chưa phải kết quả kiểm thử end-to-end.

## 7. Vấn đề kỹ thuật cần theo dõi

-   Cập nhật giao dịch gọi `toMap()` có thể ghi `createdAt` thành server
    timestamp mới.
-   Xóa danh mục chưa bảo vệ các giao dịch/ngân sách đang dùng tên danh
    mục đó.
-   Ngân sách dùng tên danh mục để đối chiếu, nên đổi tên có thể ảnh
    hưởng phép tính.
-   Kiểm tra trùng ngân sách không phải thao tác nguyên tử phía server.
-   Budget tạo type `danger`, trong khi Notifications nhận diện
    `exceeded` là loại đỏ; `danger` có thể hiển thị màu cảnh báo.
-   Cảnh báo ngân sách có ID cố định; khi đã tạo, vượt ngưỡng lại sau đó
    có thể không tạo thông báo mới.
-   Widget test hiện chỉ kiểm tra `MoneyMateApp()` tạo được object; chưa
    pump widget hoặc xác minh luồng UI.
-   Firestore Security Rules triển khai chưa được xác minh.

## 8. Truy vết

  BRD     FRD
  ------- -------------------------------------
  BR-01   FR-AUTH-01..04
  BR-02   FR-TRANS-01..09
  BR-03   FR-WALLET-01..05
  BR-04   FR-CAT-01..04
  BR-05   FR-BUD-01..06
  BR-06   FR-DASH-01
  BR-07   FR-STAT-01..04
  BR-08   FR-NOTI-01..05
  BR-09   FR-PRO-01..05
  BR-10   NFR-04 và OI-01; cần xác minh rules

## 9. Giả định và giới hạn

-   Người dùng tự nhập dữ liệu.
-   Dữ liệu tính toán phụ thuộc tính chính xác của giao dịch.
-   Chức năng cần kết nối Firebase khi truy cập dữ liệu.
-   Các hành vi được mô tả dựa trên mã nguồn đã kiểm tra; chưa có bằng
    chứng về UAT hoặc phê duyệt chính thức.
