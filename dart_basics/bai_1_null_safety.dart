// ignore_for_file: avoid_print
// Bài DartPad dùng print để hiển thị đầu ra trong Console.
void main() {
  var ten = 'Dart';
  final int namHoc = 2026;
  const double pi = 3.14159;
  String? biDanh = docBiDanh();

  print('Xin chào $ten! Năm $namHoc, pi = $pi');
  print('Bí danh: ${biDanh ?? "(chưa có)"}');
  print('Độ dài bí danh: ${biDanh?.length}');
}

// Mô phỏng nguồn dữ liệu có thể chưa có bí danh.
String? docBiDanh() => null;
