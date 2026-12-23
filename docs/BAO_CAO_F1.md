# Báo cáo Lab F1 Flutter và Dart cơ bản

**Trịnh Thanh Toàn · 221A010953 · INT421104**

## Nội dung đã triển khai

`MyApp` quản lý theme Material 3. `ProfilePage` giữ bộ đếm trong State và cập nhật bằng `setState`. `ProfileCard` là StatelessWidget, nhận các trường final qua constructor và được tách sang file riêng. Khi lượt thích bằng 0, nút giảm bị vô hiệu hóa; từ 10 trở lên, chữ lượt thích chuyển đỏ. Đặt lại đưa bộ đếm về 0. Bố cục có thể cuộn.

Hai bài nâng cao: NC1 chuyển sáng/tối và NC4 tách file thẻ hồ sơ.

## Năm bài Dart

Đã thực thi ngày 12/12/2026 bằng Dart SDK 3.10.7. Xem đầu ra nguyên văn trong `ket_qua_dart.txt`.

| Bài | Nội dung | Kết quả thực tế |
| --- | --- | --- |
| 1 | Biến và null safety | Bí danh chưa có; độ dài là null, không gây lỗi |
| 2 | Hàm và tham số đặt tên | BMI = 20.8, phân loại theo đề; đảo thứ tự tham số vẫn ra 20.8 |
| 3 | List, reduce, where | Trung bình 6.90; đạt: [7.5, 8.5, 9.0, 5.5] |
| 4 | Class, getter, toString | In hai sinh viên, xếp loại Giỏi và Trung bình |
| 5 | Map thống kê | {Giỏi: 1, Trung bình: 1} |

Điểm 8.7 và 6.4 trong dữ liệu sinh viên là dữ liệu minh họa của bài tập, không phải điểm học tập thực tế.

## Phần Thử thêm

**Bài 1:** `var ten = 'Dart'` suy luận kiểu String nên không thể gán số 10. `final namHoc` chỉ được gán một lần nên không thể gán lại năm 2027. Với bí danh null, toán tử `!` không làm phát sinh giá trị; dùng `biDanh!.length` sẽ gây lỗi null-check lúc chạy. Đó là lỗi tương tự việc sử dụng một tham chiếu null trong A1. Ví dụ dùng một hàm trả về giá trị nullable để mô phỏng nguồn dữ liệu chưa có bí danh và tránh cảnh báo dead code do biến luôn chắc chắn null.

**Bài 2:** tham số đặt tên được liên kết theo tên `canNang` và `chieuCao`, nên đổi thứ tự truyền không đổi kết quả. Giá trị 60 kg và 1.70 m là dữ liệu mẫu theo đề, không phải thông tin cơ thể của sinh viên.

## Thí nghiệm Hot Reload và Hot Restart

Đã thực hiện ngày 23/12/2026 trên Medium Phone API 37.1 bằng `flutter run`, phím `r`/`R` và thao tác UI thật. Bản thử có applicationId/namespace riêng `.remaining`; mã dự án chính vẫn khởi tạo lượt thích bằng 0. Xem [chi tiết và ảnh](KIEM_THU_BO_SUNG_2026-12-23.md).

| Thao tác | Dự kiến | Thực tế |
| --- | --- | --- |
| Bấm Thích 5 lần | Hiện 5 lượt thích | Đạt: 5 |
| Đổi seedColor và Hot Reload | Giữ 5; màu giao diện đổi | Đạt: indigo → deepOrange, vẫn 5 |
| Đổi giá trị khởi tạo likes từ 0 thành 3 rồi Hot Reload | State đang tồn tại vẫn giữ 5 | Đạt: vẫn 5 |
| Hot Restart | State mới có giá trị khởi tạo 3 | Đạt: về 3 |
| Xoay màn hình máy ảo | State Flutter thường được giữ vì FlutterActivity khai báo xử lý đổi cấu hình | Đạt: xoay ngang vẫn 3; đã trả cấu hình xoay về ban đầu |

Sau thí nghiệm cần trả seedColor về indigo và giá trị khởi tạo lượt thích về 0.

## Câu hỏi ôn tập

1. `var` suy luận kiểu nhưng vẫn có thể gán lại giá trị cùng kiểu; `final` gán một lần; `const` là hằng tại thời điểm biên dịch.
2. `?` cho phép null trong kiểu; `?.` chỉ truy cập khi khác null; `??` cung cấp giá trị thay thế; `!` khẳng định khác null và sẽ lỗi nếu khẳng định sai.
3. StatelessWidget phù hợp với thẻ hồ sơ chỉ hiển thị dữ liệu đầu vào. StatefulWidget giữ lượt thích và theme thay đổi. Sửa biến mà không `setState` sẽ không yêu cầu framework dựng lại giao diện.
4. Hot Reload nạp thay đổi và giữ State đang tồn tại; Hot Restart chạy lại ứng dụng Dart và khởi tạo lại State. Thay đổi mã native hoặc một số cấu hình nền tảng cần dừng và chạy lại đầy đủ.
5. A1 tách XML và Java, ánh xạ bằng `findViewById` rồi cập nhật View; F1 dựng cây widget bằng Dart và mô tả UI từ State. Vòng đời State của từng widget không đồng nhất với vòng đời Activity của Android.

## Xác minh và phần còn thiếu

- Đã định dạng 8 file Dart và chạy phân tích mã: **No issues found!**
- Đã chạy thật 5 bài Dart; lưu đầu ra văn bản.
- Bảng Hot Reload/Restart đã có kết quả thật và ảnh trong tài liệu bổ sung. Còn ảnh flutter doctor/console, ảnh app có ít nhất 10 lượt thích, báo cáo Word/PDF và video tối đa 2 phút có giọng thuyết minh.
- Repo Public: `F1_221A010953`.

## Kiểm thử trên máy ảo ngày 13/12/2026

Flutter build và cài APK thành công từ PowerShell thường. Mở lại F1 từ launcher, thấy hồ sơ và lượt thích ban đầu bằng 0. Bấm Thích 10 lần, chữ đổi màu đỏ. Đổi sang chế độ tối giữ 10 lượt. Bấm giảm còn 9 và chữ trở về màu thường. Bấm đặt lại về 0 và nút giảm bị vô hiệu. Tại thời điểm 13/12 chưa chạy widget test/Hot Reload; các lượt sau đã có 2 widget test đạt và thí nghiệm Reload/Restart ngày 23/12 ở phần trên.
