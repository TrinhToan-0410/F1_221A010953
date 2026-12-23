# Kiểm thử bổ sung F1 — 23/12/2026

Thử trên Medium Phone API 37.1 bằng bản sao mã cùng phiên bản, chỉ đổi applicationId/namespace/lớp MainActivity thành `vn.edu.vhu.ltdd.f1_hello.remaining`. Hai thay đổi Dart được làm trong bản thử theo đúng thí nghiệm của đề; không thay giá trị khởi tạo 0 hay màu mặc định trong dự án chính.

1. Chạy `flutter run --debug -d emulator-5554 --no-pub`, bấm Thích 5 lần: [ảnh trước reload](minh_chung/hot_reload_01_truoc.png).
2. Đổi `Colors.indigo` thành `Colors.deepOrange`, gửi `r`: CLI báo `Reloaded 1 of 741 libraries in 2,048ms`; [màu đổi, lượt thích vẫn 5](minh_chung/hot_reload_02_doi_mau.png).
3. Đổi giá trị khởi tạo `_likes` từ 0 thành 3, gửi `r`: CLI báo `Reloaded 1 of 741 libraries in 943ms`; [State cũ vẫn 5](minh_chung/hot_reload_03_giu_state.png).
4. Gửi `R`: CLI báo `Restarted application in 6,939ms`; [State mới là 3](minh_chung/hot_restart_04_state_moi.png).
5. Xoay ngang: [vẫn 3](minh_chung/hot_restart_05_xoay_ngang.png). Đã trả `accelerometer_rotation` và `user_rotation` về giá trị trước kiểm thử, rồi thoát phiên Flutter bằng `q`.

[Đối chiếu máy đọc](doi_chieu_hot_reload.json). Ảnh/XML lấy trực tiếp từ máy ảo, không dựng lại giao diện. Đây là minh chứng các thao tác đã thử, không phải video có thuyết minh theo yêu cầu báo cáo cuối.
