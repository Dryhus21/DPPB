import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus4PilihanLayanan(),
  ));
}

// TODO 1: Buat class turunan dari StatefulWidget
class Kasus4PilihanLayanan extends StatefulWidget {
  const Kasus4PilihanLayanan({super.key});

  // TODO 2: Override method createState
  @override
  State<Kasus4PilihanLayanan> createState() => _Kasus4PilihanLayananState();
}

// TODO 3: Buat class State yang terkait dengan Kasus4PilihanLayanan
class _Kasus4PilihanLayananState extends State<Kasus4PilihanLayanan> {
  final List<String> _daftarLayanan = const [
    'Administrasi Kependudukan',
    'Perizinan Usaha',
    'Pajak dan Retribusi Daerah',
    'Layanan Kesehatan',
  ];

  String? _layananTerpilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 4: Layanan Publik'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih jenis layanan loket yang dibutuhkan:',
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            // TODO 4: Kelompokkan RadioListTile menggunakan RadioGroup
            RadioGroup<String>(
              groupValue: _layananTerpilih,
              onChanged: (String? nilai) {
                setState(() {
                  _layananTerpilih = nilai;
                });
              },
              child: Column(
                children: [
                  for (final layanan in _daftarLayanan)
                    RadioListTile<String>(
                      title: Text(layanan),
                      value: layanan,
                    ),
                ],
              ),
            ),
            const Divider(),
            // TODO 5: Tampilkan layanan yang sedang dipilih
            Text(
              _layananTerpilih == null
                  ? 'Belum ada layanan yang dipilih'
                  : 'Layanan terpilih: $_layananTerpilih',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                color: _layananTerpilih == null ? Colors.grey : Colors.indigo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
