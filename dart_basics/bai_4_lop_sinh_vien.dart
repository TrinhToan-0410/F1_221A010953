// ignore_for_file: avoid_print
class SinhVien {
  const SinhVien(this.hoTen, this.mssv, this.diemTB);

  final String hoTen;
  final String mssv;
  final double diemTB;

  String get xepLoai {
    if (diemTB >= 8.5) return 'Giỏi';
    if (diemTB >= 7) return 'Khá';
    if (diemTB >= 5) return 'Trung bình';
    return 'Yếu';
  }

  @override
  String toString() => '$mssv – $hoTen – $diemTB ($xepLoai)';
}

const danhSachMau = [
  SinhVien('Trịnh Thanh Toàn', '221A010953', 8.7),
  SinhVien('Trần Thị B', '2201234568', 6.4),
];

void main() {
  for (final sinhVien in danhSachMau) {
    print(sinhVien);
  }
}
