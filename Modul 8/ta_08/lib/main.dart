import 'package:flutter/material.dart';
import 'halaman_utama.dart';

void main() {
  runApp(MyApp());
}

// Titik masuk aplikasi: mengatur judul, tema warna dasar, dan halaman pertama
// yang ditampilkan (HalamanUtama).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentra UMKM & Kreatif Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      home: HalamanUtama(),
    );
  }
}
