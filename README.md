# Lab F1 Hồ sơ của tôi

Trịnh Thanh Toàn · MSSV **221A010953** · Lớp **INT421104**

## Chức năng theo đề

- App Material 3 có họ tên, MSSV, lớp và avatar chữ T.
- Bộ đếm tăng, giảm không âm, đặt lại; chữ đỏ khi có ít nhất 10 lượt thích.
- **NC1:** chuyển giao diện sáng/tối, giữ nguyên lượt thích.
- **NC4:** tách `ProfileCard` vào `lib/widgets/profile_card.dart`.
- Có vùng cuộn để sử dụng khi màn hình ngang hoặc màn hình nhỏ.
- Năm bài Dart cơ bản nằm trong `dart_basics/`.

## Chạy và kiểm tra

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

Chạy riêng bài Dart, ví dụ: `dart dart_basics/bai_3_danh_sach.dart`.

## Kết quả xác minh

Ngày 12/12/2026 đã chạy đủ 5 chương trình Dart bằng SDK 3.10.7; đầu ra thật được lưu ở [docs/ket_qua_dart.txt](docs/ket_qua_dart.txt). Phân tích `lib`, `dart_basics` và `test` bằng Dart analyzer: **No issues found!**

Chưa chạy widget test và chưa build APK trong phiên này: công cụ Flutter bị từ chối ghi tệp khóa tại SDK `D:\AndroidStudio\flutter\bin\cache\lockfile`. Không đánh dấu hai bước này là đạt. Hai widget test đã chuẩn bị cho bộ đếm, đổi theme và bố cục ngang.

## Nộp bài

Nộp repo **Public `F1_221A010953`** qua Google Classroom thay cho `.zip`. Repo này chưa được tạo. Báo cáo nguồn: [docs/BAO_CAO_F1.md](docs/BAO_CAO_F1.md).

Chỉ commit với thông điệp tiếng Việt có dấu và đưa lên GitHub sau khi bài hoàn thiện, kiểm tra xong. Không đưa `build/`, `.dart_tool/` hoặc cấu hình riêng của máy lên repo.

## Kiểm thử trên máy ảo ngày 13/12/2026

Flutter build và cài APK thành công từ PowerShell thường. Mở lại F1 từ launcher, thấy hồ sơ và lượt thích ban đầu bằng 0. Bấm Thích 10 lần, chữ đổi màu đỏ. Đổi sang chế độ tối giữ 10 lượt. Bấm giảm còn 9 và chữ trở về màu thường. Bấm đặt lại về 0 và nút giảm bị vô hiệu. Chưa chạy widget test hoặc thử Hot Reload/Restart.
