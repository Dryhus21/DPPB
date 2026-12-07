import 'package:flutter/material.dart';

import 'halaman_detail_pengajuan.dart';
import 'halaman_utama.dart';

void main() {
  runApp(AplikasiLayananWarga());
}

class AplikasiLayananWarga extends StatelessWidget {
  const AplikasiLayananWarga({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Layanan Warga Kelurahan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF0B5394),
        ),
        scaffoldBackgroundColor: Color(0xFFF4F6F9),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF0B2A4A),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) {
          return HalamanUtama();
        },
        '/detail-pengajuan': (context) {
          return HalamanDetailPengajuan();
        },
      },
    );
  }
}
