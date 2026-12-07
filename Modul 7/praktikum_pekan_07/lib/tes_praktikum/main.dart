import 'package:flutter/material.dart';

// Titik masuk aplikasi (entry point)
void main() {
  runApp(
    MaterialApp(
      // Menyembunyikan banner debug di pojok kanan atas
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Warna latar belakang abu-abu terang untuk seluruh halaman
        backgroundColor: Colors.grey[100],
        // AppBar sebagai judul aplikasi
        appBar: AppBar(
          title: Text('Info Transit Kota Bandung'),
          backgroundColor: Colors.blueGrey[900],
          foregroundColor: Colors.white,
        ),
        // Body dibuat scrollable agar aman di layar kecil
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Kartu header di bagian paling atas
              buildHeaderCard(),
              SizedBox(height: 16), // Jarak antar widget
              // Bar status operasional terminal
              buildStatusBar(),
              SizedBox(height: 16),
              // Grid ringkasan armada (bus dan LRT)
              buildArmadaGrid(),
              SizedBox(height: 16),
              // Banner foto beserta badge overlay
              buildFotoBannerStack(),
            ],
          ),
        ),
      ),
    ),
  );
}

// Membuat kartu header bergradasi biru dengan ikon bus dan judul terminal
Widget buildHeaderCard() {
  return Container(
    // Lebar memenuhi layar
    width: double.infinity,
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      // Sudut membulat
      borderRadius: BorderRadius.circular(14),
      // Latar belakang gradasi dari biru tua ke biru muda
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Colors.blue.shade900, Colors.blue.shade600],
      ),
      // Bayangan agar kartu terlihat menonjol
      boxShadow: [
        BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
      ],
    ),
    // Baris berisi ikon dan teks judul
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Ikon bus berwarna putih
        Icon(Icons.directions_bus, color: Colors.white, size: 32),
        SizedBox(width: 12),
        // Nama terminal
        Text(
          'Terminal Kota Bandung',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    ),
  );
}

// Membuat bar status berisi jam operasional dan label kondisi
Widget buildStatusBar() {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      // Latar putih dengan border abu-abu tipis
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Row(
      children: [
        // Ikon jam berwarna oranye
        Icon(Icons.access_time, color: Colors.orange),
        SizedBox(width: 8),
        // Teks jam operasional
        Text('Operasional: 05.00 - 23.00'),
        // Spacer mendorong badge ke ujung kanan
        Spacer(),
        // Badge hijau bertuliskan LANCAR
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green.shade100,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text('LANCAR', style: TextStyle(color: Colors.green.shade900)),
        ),
      ],
    ),
  );
}

// Membuat dua kotak armada berdampingan: bus utama (60%) dan LRT feeder (40%)
Widget buildArmadaGrid() {
  return Row(
    children: [
      // Kotak kiri (lebih lebar, flex 3) untuk bus utama
      Expanded(
        flex: 3,
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              // Baris ikon dan persentase kapasitas
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.directions_bus, color: Colors.teal),
                  Text(
                    '60% KAPASITAS',
                    style: TextStyle(fontSize: 9, color: Colors.teal),
                  ),
                ],
              ),
              SizedBox(height: 8),
              // Jumlah bus utama
              Text(
                '18 Bus Utama',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      SizedBox(width: 12), // Jarak antar kotak
      // Kotak kanan (lebih kecil, flex 2) untuk LRT feeder
      Expanded(
        flex: 2,
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.indigo.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              // Baris ikon dan persentase
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.tram, color: Colors.indigo),
                  Text(
                    '40%',
                    style: TextStyle(fontSize: 9, color: Colors.indigo),
                  ),
                ],
              ),
              SizedBox(height: 8),
              // Jumlah LRT feeder
              Text(
                '6 LRT Feeder',
                style: TextStyle(fontSize: 9, color: Colors.indigo),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

// Membuat kartu foto dengan badge overlay di pojok kanan atas
Widget buildFotoBannerStack() {
  return Stack(
    // clipBehavior none agar badge tetap terlihat walau keluar batas
    clipBehavior: Clip.none,
    children: [
      // Kartu utama berisi gambar dan keterangan
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Membungkus gambar dengan sudut membulat di bagian atas
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                'assets/images/terminal.png',
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
                // Fallback jika gambar gagal dimuat
                errorBuilder: (context, error, stackTree) {
                  return Container(
                    height: 130,
                    color: Colors.blueGrey[200],
                    child: Center(
                      child: Icon(
                        Icons.image,
                        size: 40,
                        color: Colors.blueGrey,
                      ),
                    ),
                  );
                },
              ),
            ),
            // Keterangan di bawah gambar
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 18, color: Colors.blueGrey),
                  SizedBox(width: 8),
                  // Expanded agar teks mengisi sisa ruang dan membungkus baris
                  Expanded(
                    child: Text(
                      'Pemantauan kamera telemetri dan CCTV halte cerdas beroperasi 24 jam untuk keselamatan publik.',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.blueGrey[800],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Badge merah kecil menempel di atas gambar (pojok kanan atas)
      Positioned(
        top: 10,
        right: 10,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red[700],
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    ],
  );
}
