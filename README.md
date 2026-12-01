# MoneyMate – Personal Finance Management App

**Take Control of Your Money, Manage Your Future.**

MoneyMate is a personal finance management mobile application developed using Flutter and Firebase. It helps users track income and expenses, manage wallets, organize financial categories, and monitor monthly budgets.

MoneyMate là ứng dụng quản lý tài chính cá nhân trên nền tảng mobile, được phát triển bằng Flutter và Firebase. Ứng dụng hỗ trợ người dùng theo dõi thu nhập, chi tiêu, quản lý ví tiền, danh mục và ngân sách hằng tháng.

---

## 1. Project Overview

MoneyMate aims to provide a simple and convenient solution for managing personal finances. Users can monitor their financial activities, track spending habits, and manage their budgets through an intuitive interface.

Dự án hướng đến việc xây dựng một giải pháp quản lý tài chính đơn giản và thuận tiện. Người dùng có thể theo dõi các hoạt động tài chính, kiểm soát thói quen chi tiêu và quản lý ngân sách thông qua giao diện trực quan.

| Information | Details |
|---|---|
| Project Name | MoneyMate |
| Project Type | Personal Finance Management App |
| Platform | Android |
| Framework | Flutter |
| Programming Language | Dart |
| Backend | Firebase |
| Database | Cloud Firestore |
| Authentication | Firebase Authentication |
| Version | 1.0.0 |

## 2. Key Features

### 2.1. User Authentication

- Register a new account using email and password.
- Log in and log out securely.
- Reset forgotten passwords.

Hỗ trợ đăng ký tài khoản, đăng nhập, đăng xuất và đặt lại mật khẩu thông qua Firebase Authentication.

### 2.2. Dashboard

- Display total balance.
- Show total income and expenses.
- Provide quick access to important features.
- Display recent transactions.
- Show unread notification count.

Cung cấp cái nhìn tổng quan về tình hình tài chính, bao gồm số dư hiện tại, tổng thu nhập, tổng chi tiêu và các giao dịch gần đây.

### 2.3. Transaction Management

- Add income and expense transactions.
- Edit and delete existing transactions.
- Organize transactions by category.
- Store transaction title, amount, date, and notes.
- Search and filter transactions.

Cho phép người dùng quản lý các giao dịch thu chi, chỉnh sửa thông tin, phân loại và tìm kiếm giao dịch khi cần thiết.

### 2.4. Category Management

- Create custom income and expense categories.
- Edit category information.
- Delete categories.
- Organize transactions using categories.

Hỗ trợ tạo, chỉnh sửa và xóa danh mục thu nhập, chi tiêu để việc phân loại giao dịch trở nên dễ dàng hơn.

### 2.5. Wallet Management

- Create new wallets.
- Edit wallet information.
- Delete wallets.
- Manage different sources of money.

Cho phép người dùng tạo và quản lý nhiều ví tiền, giúp theo dõi các nguồn tiền khác nhau.

### 2.6. Budget Management

- Create monthly budgets.
- Set spending limits by category.
- Track budget progress.
- View remaining budget.
- Monitor overspending.

Hỗ trợ thiết lập ngân sách theo tháng và danh mục, theo dõi tiến độ chi tiêu, số tiền còn lại và tình trạng vượt ngân sách.

### 2.7. Statistics

- View financial statistics.
- Analyze income and expenses.
- Monitor spending activities.

Cung cấp thông tin thống kê giúp người dùng theo dõi và đánh giá tình hình tài chính cá nhân.

### 2.8. Notifications

- View in-app notifications.
- Track unread notifications.
- Mark notifications as read.

Hỗ trợ quản lý thông báo ngay bên trong ứng dụng, giúp người dùng theo dõi các thông tin liên quan.

## 3. Technology Stack

The project uses Flutter for mobile development and Firebase for backend services and data storage.

Dự án sử dụng Flutter để phát triển giao diện mobile và Firebase để xử lý xác thực người dùng, lưu trữ dữ liệu.

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Main programming language |
| Firebase Core | Firebase initialization |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Material Design | User interface components |
| Git | Version control |
| GitHub | Source code hosting |
| Android Studio | Development environment |
| Visual Studio Code | Code editor |

### Main Dependencies

Các thư viện chính được sử dụng trong dự án:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  firebase_core: ^4.7.0
  firebase_auth: ^6.4.0
  cloud_firestore: ^6.3.0
```

## 4. Application Screens

MoneyMate includes the following main screens:

- Login & Register
- Dashboard
- Transactions
- Add / Edit Transaction
- Categories Management
- Wallets Management
- Budgets Management
- Statistics
- Profile
- Notifications

Ứng dụng bao gồm các màn hình chính phục vụ việc xác thực tài khoản, quản lý giao dịch, danh mục, ví tiền, ngân sách và theo dõi thống kê tài chính.

### Screenshots

Screenshots of the application will be added here to demonstrate the user interface and main functionalities.

Ảnh giao diện thực tế của ứng dụng sẽ được bổ sung để minh họa các chức năng chính.

<!-- Add actual application screenshots here when available. -->

## 5. Project Structure

The project follows a structured organization to separate UI components, data models, and business logic.

Mã nguồn được tổ chức thành các thư mục riêng biệt nhằm phân tách giao diện, mô hình dữ liệu và xử lý nghiệp vụ.

```text
MoneyMate/
│
├── android/
│
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   │
│   ├── models/
│   │
│   ├── services/
│   │
│   └── screens/
│       ├── transactions/
│       ├── categories/
│       ├── wallets/
│       ├── budgets/
│       ├── statistics/
│       ├── profile/
│       └── notifications/
│
├── test/
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

| Directory / File | Description |
|---|---|
| `android/` | Android-specific configuration |
| `lib/models/` | Data models |
| `lib/services/` | Application services and Firebase operations |
| `lib/screens/` | Application screens and UI |
| `firebase_options.dart` | Firebase configuration generated by FlutterFire |
| `pubspec.yaml` | Project dependencies and configuration |
| `test/` | Application tests |

## 6. Getting Started

Follow these steps to download, install dependencies, and run MoneyMate locally.

Thực hiện các bước dưới đây để tải mã nguồn, cài đặt thư viện và chạy ứng dụng trên thiết bị Android.

### 6.1. Prerequisites

Make sure the following tools are installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android SDK
- Git

Đảm bảo môi trường phát triển đã được cài đặt đầy đủ trước khi chạy ứng dụng.

Check your Flutter environment:

```bash
flutter doctor
```

### 6.2. Clone the Repository

Clone the project from GitHub:

```bash
git clone https://github.com/QuanHuynh1005/MoneyMate.git
```

Navigate to the project directory:

```bash
cd MoneyMate
```

### 6.3. Install Dependencies

Run the following command to install the required packages:

```bash
flutter pub get
```

Lệnh này sẽ tự động tải các thư viện được khai báo trong `pubspec.yaml`.

### 6.4. Firebase Configuration

MoneyMate has been configured to connect to its Firebase project. Users do not need to create their own Firebase project or log in to Firebase Console to run the application.

Dự án đã được cấu hình sẵn Firebase. Người tải mã nguồn không cần tạo Firebase Project riêng hoặc đăng nhập Firebase Console.

The application uses the following Firebase services:

- Firebase Authentication
- Cloud Firestore

Android package name:

```text
com.example.moneymate
```

The Firebase configuration files required by the project are:

```text
lib/firebase_options.dart
android/app/google-services.json
```

Make sure these files are included in the GitHub repository. Nếu thiếu các file cấu hình cần thiết, ứng dụng có thể không khởi tạo hoặc kết nối được với Firebase.

### 6.5. Run the Application

Connect an Android device with USB debugging enabled or start an Android emulator.

Kết nối điện thoại Android với máy tính bằng USB và bật USB Debugging, hoặc khởi động Android Emulator.

Check available devices:

```bash
flutter devices
```

Run the application:

```bash
flutter run
```

To run on a specific device:

```bash
flutter run -d <device_id>
```

Sau khi build thành công, ứng dụng sẽ được cài đặt và khởi chạy trên thiết bị Android đã chọn.

## 7. Build APK

To generate a release APK, execute:

```bash
flutter build apk --release
```

The generated APK will be located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Bạn có thể sử dụng file APK để cài đặt ứng dụng trên thiết bị Android tương thích.

## 8. Security

MoneyMate uses Firebase Authentication and Cloud Firestore to handle user authentication and application data.

Dự án sử dụng Firebase để xác thực người dùng và lưu trữ dữ liệu tài chính.

Security considerations:

- Configure Firestore Security Rules to ensure users can only access their own data.
- Avoid unrestricted read and write permissions.
- Never commit Firebase service account private keys or other sensitive credentials.
- Review database permissions before deploying the application.

Cần thiết lập Firestore Security Rules phù hợp để bảo vệ dữ liệu và ngăn người dùng truy cập trái phép vào thông tin của tài khoản khác.

## 9. Future Improvements

Potential improvements for future versions include:

- Add more financial reports and visual charts.
- Support recurring transactions.
- Improve budget alerts and spending notifications.
- Support additional currencies.
- Improve UI/UX and application performance.
- Expand automated testing and test coverage.

Một số định hướng phát triển trong tương lai nhằm nâng cao trải nghiệm người dùng, khả năng phân tích tài chính và độ ổn định của ứng dụng.

## 10. Author

**Huỳnh Quang Minh Quân**

- GitHub: [QuanHuynh1005](https://github.com/QuanHuynh1005)
- Repository: [MoneyMate](https://github.com/QuanHuynh1005/MoneyMate)

MoneyMate – Take Control of Your Money, Manage Your Future.