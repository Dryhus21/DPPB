import 'package:flutter/material.dart';

import 'data/layanan_data.dart';
import 'halaman_formulir.dart';
import 'models/layanan.dart';
import 'tabs/tab_beranda.dart';
import 'tabs/tab_profil.dart';
import 'tabs/tab_riwayat.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() {
    return _HalamanUtamaState();
  }
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int indeksTab = 0;
  final List<Pengajuan> daftarPengajuan = [];

  Future<void> bukaFormulir(JenisLayanan layanan) async {
    final hasil = await Navigator.push<Pengajuan>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return HalamanFormulir(layanan: layanan);
        },
      ),
    );

    if (hasil == null || !mounted) {
      return;
    }

    setState(() {
      daftarPengajuan.insert(0, hasil);
      indeksTab = 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pengajuan ${hasil.nomorTiket} berhasil dikirim.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void bukaDetail(Pengajuan pengajuan) {
    Navigator.pushNamed(
      context,
      '/detail-pengajuan',
      arguments: pengajuan,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> halamanTab = [
      TabBeranda(
        daftarLayanan: daftarLayanan,
        onPilihLayanan: bukaFormulir,
      ),
      TabRiwayat(
        daftarPengajuan: daftarPengajuan,
        onBuatPengajuan: () {
          setState(() {
            indeksTab = 0;
          });
        },
        onPilihPengajuan: bukaDetail,
      ),
      TabProfil(
        daftarPengajuan: daftarPengajuan,
        jumlahLayanan: daftarLayanan.length,
      ),
    ];

    final List<String> judulTab = [
      'Layanan Warga',
      'Riwayat Pengajuan',
      'Profil Warga',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          judulTab[indeksTab],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: halamanTab[indeksTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indeksTab,
        onTap: (index) {
          setState(() {
            indeksTab = index;
          });
        },
        selectedItemColor: Color(0xFF0B5394),
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
