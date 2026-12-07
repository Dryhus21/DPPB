import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus1CitizenCard(
      namaWarga: 'Asep Ridwan',
      nik: '3273012903990001',
      wilayah: 'Coblong, Kota Bandung',
    ),
  ));
}

// TODO 1: Jadikan class ini sebagai turunan dari StatelessWidget
class Kasus1CitizenCard extends StatelessWidget {
  final String namaWarga;
  final String nik;
  final String wilayah;

  // TODO 2: Lengkapi constructor dengan Named Arguments dan super.key
  const Kasus1CitizenCard({
    super.key,
    required this.namaWarga,
    required this.nik,
    required this.wilayah,
  });

  // TODO 3: Beri anotasi override dan definisikan method build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 1: Kartu Warga Cerdas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(16.0),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'KARTU IDENTITAS WARGA CERDAS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                    color: Colors.indigo,
                  ),
                ),
                const Divider(thickness: 1.5),
                const SizedBox(height: 10),
                // TODO 4: Tampilkan data properti namaWarga, nik, dan wilayah
                Text('Nama Lengkap : $namaWarga'),
                Text('NIK          : $nik'),
                Text('Wilayah Dom. : $wilayah'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// TODO 5: Mengapa kartu identitas ini cukup menggunakan StatelessWidget?
// Kesimpulan: Seluruh data pada kartu (namaWarga, nik, wilayah) dikirim sekali
// lewat constructor dan tidak pernah berubah selama widget hidup. Tidak ada
// interaksi pengguna yang mengubah tampilan, sehingga tidak dibutuhkan state
// dan widget tidak perlu di-rebuild.
