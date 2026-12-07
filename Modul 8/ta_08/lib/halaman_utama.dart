import 'package:flutter/material.dart';

import 'data/sentra_data.dart';
import 'models/sentra_model.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  // Bagian 1: banner ringkasan komitmen pemberdayaan sentra industri.
  // Gradien dibuat gelap muda supaya teks putih tetap terbaca.
  Widget buildBannerRingkasan() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.indigo.shade700, Colors.blue.shade400],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.storefront, color: Colors.white, size: 22),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Pemberdayaan Sentra Industri Rakyat & UMKM Kota Bandung',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Bersama membangkitkan industri rakyat unggulan Kota Bandung.',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          SizedBox(height: 14),
          Row(
            children: [
              _buildBannerStat('12.400+', 'Perajin Aktif'),
              SizedBox(width: 24),
              _buildBannerStat('4', 'Klaster Unggulan'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBannerStat(String nilai, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          nilai,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }

  // Bagian 2: grid 2 kolom berisi klaster unggulan. Grid berada di dalam
  // SingleChildScrollView, jadi scroll-nya dimatikan dan shrinkWrap aktif.
  Widget buildKlasterGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Klaster Unggulan Sentra Industri',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: klasterUnggulan.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.4,
          ),
          itemBuilder: (BuildContext context, int index) {
            final klaster = klasterUnggulan[index];

            return Card(
              elevation: 1.5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: klaster.warna.withValues(alpha: 0.12),
                      radius: 18,
                      child: Icon(klaster.ikon, color: klaster.warna, size: 18),
                    ),
                    SizedBox(width: 8),
                    // Expanded mencegah baris teks melewati lebar kartu.
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            klaster.nama,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            klaster.kawasan,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey.shade600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 3),
                          Text(
                            '${klaster.jumlahUkm} UKM aktif',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: klaster.warna,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Bagian 3: direktori sentra binaan dari dataSentra. ListView.builder
  // dipakai supaya daftar tetap ringan walau nanti datanya ditambah.
  Widget buildSentraDirectory() {
    final List<SentraModel> daftarSentra = dataSentra
        .map((map) => SentraModel.fromMap(map))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Direktori Unit Sentra Binaan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: daftarSentra.length,
          itemBuilder: (BuildContext context, int index) {
            final sentra = daftarSentra[index];
            final bool mandiri = sentra.isBinaanMandiri;
            final MaterialColor warnaStatus = mandiri ? Colors.green : Colors.blue;

            return Card(
              elevation: 2,
              margin: EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                leading: CircleAvatar(
                  backgroundColor: warnaStatus.shade50,
                  child: Icon(Icons.factory, color: warnaStatus),
                ),
                title: Text(
                  sentra.nama,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(sentra.kawasan, style: TextStyle(fontSize: 12)),
                    SizedBox(height: 2),
                    Text(
                      '${sentra.jumlahPerajin} unit perajin aktif | ${sentra.jamBuka}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                trailing: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: warnaStatus.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    sentra.statusBinaan,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: warnaStatus.shade800,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sentra UMKM & Kreatif Bandung',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      // Seluruh bagian ditumpuk dalam Column di dalam SingleChildScrollView
      // agar halaman bisa digulir sebagai satu kesatuan.
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildBannerRingkasan(),
            SizedBox(height: 18),
            buildKlasterGrid(),
            SizedBox(height: 18),
            buildSentraDirectory(),
          ],
        ),
      ),
    );
  }
}

