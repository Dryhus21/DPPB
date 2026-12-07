import 'package:flutter_test/flutter_test.dart';
import 'package:tes_akhir_11_707012530010/main.dart';

void main() {
  testWidgets('Menampilkan beranda Layanan Penumpang Transjakarta', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TransjakartaApp());
    expect(find.text('Transjakarta'), findsOneWidget);
    expect(find.text('Daftar Halte'), findsOneWidget);
    expect(find.text('Audio Halte'), findsOneWidget);
    expect(find.text('Video'), findsOneWidget);
  });
}
