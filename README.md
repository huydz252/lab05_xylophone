# Lab 5: Xylophone

## Nội dung đã thực hiện

7 phím màu Expanded và TextButton; audioplayers AudioPool hỗ trợ chạm nhanh, nhiều nốt; 7 WAV gốc được tổng hợp theo tần số C4 đến B4 và đóng gói trong assets/. Có trạng thái nạp và lỗi âm thanh.

## Chạy ứng dụng

Yêu cầu Flutter stable (Dart >= 3.10). Mở terminal ngay trong thư mục này:

```powershell
flutter pub get
flutter run -d chrome
```

Android: mở emulator hoặc nối điện thoại và bật USB debugging, chạy `flutter devices`, sau đó:

```powershell
flutter run -d <device_id>
```

```powershell
flutter analyze
flutter build web
flutter build apk --debug
```

Mã nguồn chính: `lib/`. Cấu hình dependency và assets: `pubspec.yaml`. Đây là một dự án Flutter độc lập, không phụ thuộc các lab khác.

## Tài nguyên

Các hình hình học/âm thanh được tạo cục bộ cho bài thực hành; không tải từ mạng lúc chạy. Có thể thay bằng tài nguyên riêng nếu giữ tên file và khai báo pubspec.
