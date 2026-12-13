import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:f1_hello/main.dart';

void main() {
  testWidgets('Bộ đếm không âm, đổi đỏ từ 10 và đặt lại được', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Trịnh Thanh Toàn'), findsOneWidget);
    expect(find.text('MSSV: 221A010953'), findsOneWidget);
    expect(find.text('Lớp: INT421104'), findsOneWidget);

    await tester.tap(find.byTooltip('Giảm lượt thích'));
    await tester.pump();
    expect(find.text('Lượt thích: 0'), findsOneWidget);
    for (var i = 0; i < 10; i++) {
      await tester.tap(find.text('Thích'));
      await tester.pump();
    }
    final likes = tester.widget<Text>(find.text('Lượt thích: 10'));
    expect(likes.style?.color, Colors.red);

    await tester.tap(find.byTooltip('Giảm lượt thích'));
    await tester.pump();
    expect(find.text('Lượt thích: 9'), findsOneWidget);
    await tester.tap(find.byTooltip('Đặt lại'));
    await tester.pump();
    expect(find.text('Lượt thích: 0'), findsOneWidget);
  });

  testWidgets('Đổi giao diện giữ lượt thích, màn hình ngang không tràn', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Thích'));
    await tester.tap(find.text('Thích'));
    await tester.pump();
    await tester.tap(find.byTooltip('Đổi giao diện'));
    await tester.pumpAndSettle();
    expect(find.text('Lượt thích: 1'), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(tester.takeException(), isNull);
  });
}
