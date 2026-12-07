import 'package:flutter_test/flutter_test.dart';

import 'package:tes_akhir_09_707012530010/main.dart';

void main() {
  testWidgets('Halaman beranda menampilkan daftar layanan', (tester) async {
    await tester.pumpWidget(const AplikasiLayananWarga());
    await tester.pump();

    expect(find.text('Layanan Warga'), findsOneWidget);
    expect(find.text('Surat Pengantar Domisili'), findsOneWidget);
  });
}
