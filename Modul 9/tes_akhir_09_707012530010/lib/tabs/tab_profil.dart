import 'package:flutter/material.dart';

import '../models/layanan.dart';

class TabProfil extends StatelessWidget {
  final List<Pengajuan> daftarPengajuan;
  final int jumlahLayanan;

  const TabProfil({
    super.key,
    required this.daftarPengajuan,
    required this.jumlahLayanan,
  });

  int get jumlahMenunggu {
    return daftarPengajuan
        .where((pengajuan) => pengajuan.status == StatusPengajuan.menunggu)
        .length;
  }

  int get jumlahSelesai {
    return daftarPengajuan
        .where((pengajuan) => pengajuan.status == StatusPengajuan.selesai)
        .length;
  }

  Widget buildBarisInfo(IconData ikon, String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 19, color: const Color(0xFF0B5394)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 11.5),
                ),
                const SizedBox(height: 2),
                Text(
                  nilai,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildKartuStatistik(String nilai, String label, Color warna) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: warna.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              nilai,
              style: TextStyle(
                color: warna,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: const Color(0xFF0B5394).withValues(alpha: 0.1),
              child: const Icon(
                Icons.person,
                size: 46,
                color: Color(0xFF0B5394),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Warga Kelurahan Braga',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            'Kecamatan Sumur Bandung, Kota Bandung',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              buildKartuStatistik(
                '${daftarPengajuan.length}',
                'Pengajuan',
                const Color(0xFF0B5394),
              ),
              const SizedBox(width: 10),
              buildKartuStatistik(
                '$jumlahMenunggu',
                'Menunggu',
                const Color(0xFFB45309),
              ),
              const SizedBox(width: 10),
              buildKartuStatistik(
                '$jumlahSelesai',
                'Selesai',
                const Color(0xFF0F766E),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Data Warga',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  buildBarisInfo(
                    Icons.badge_outlined,
                    'NIK',
                    '3273 •••• •••• 0002',
                  ),
                  buildBarisInfo(
                    Icons.location_on_outlined,
                    'Alamat',
                    'Jl. Braga No. 12, Kelurahan Braga',
                  ),
                  buildBarisInfo(
                    Icons.phone_outlined,
                    'Nomor HP',
                    '0812 •••• 7788',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tentang Aplikasi',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  buildBarisInfo(
                    Icons.apps,
                    'Nama aplikasi',
                    'Layanan Warga Kelurahan',
                  ),
                  buildBarisInfo(
                    Icons.category_outlined,
                    'Jenis layanan',
                    '$jumlahLayanan layanan administrasi',
                  ),
                  buildBarisInfo(
                    Icons.verified_outlined,
                    'Versi',
                    '1.0.0',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Layanan Warga Kelurahan',
                applicationVersion: '1.0.0',
                applicationLegalese:
                    'Dinas Komunikasi dan Informatika Kota Bandung',
                children: [
                  const SizedBox(height: 12),
                  Text(
                    'Prototipe layanan administrasi kelurahan untuk '
                    'mempermudah pengajuan surat warga.',
                    style: TextStyle(color: Colors.grey.shade700, height: 1.4),
                  ),
                ],
              );
            },
            icon: const Icon(Icons.info_outline),
            label: const Text('Tentang Aplikasi'),
          ),
        ],
      ),
    );
  }
}
