// ignore_for_file: avoid_print
void main() {
  final diem = <double>[7.5, 4.0, 8.5, 9.0, 5.5];
  final trungBinh = diem.reduce((a, b) => a + b) / diem.length;
  final dat = diem.where((d) => d >= 5).toList();
  print('Điểm TB: ${trungBinh.toStringAsFixed(2)}; đạt: $dat');
}
