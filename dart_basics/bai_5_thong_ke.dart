// ignore_for_file: avoid_print
import 'bai_4_lop_sinh_vien.dart';

void main() {
  final thongKe = <String, int>{};
  for (final sinhVien in danhSachMau) {
    final loai = sinhVien.xepLoai;
    thongKe[loai] = (thongKe[loai] ?? 0) + 1;
  }
  print(thongKe);
}
