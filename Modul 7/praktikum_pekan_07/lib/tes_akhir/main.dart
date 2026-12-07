import 'package:flutter/material.dart';

// Entry point aplikasi Bandung Emergency 112
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: Text('Bandung Emergency 112'),
          backgroundColor: Colors.red[900],
          foregroundColor: Colors.white,
        ),
        // Layout utama scrollable agar aman di layar kecil
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              buildHeaderCard(),
              SizedBox(height: 26), // Extra space untuk badge yang mengambang
              buildStatusBanner(),
              SizedBox(height: 16),
              buildLayananMenu(),
              SizedBox(height: 16),
              buildPoskoCard(),
            ],
          ),
        ),
      ),
    ),
  );
}

// Header identitas resmi layanan darurat
Widget buildHeaderCard() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Colors.red.shade900, Colors.red.shade600],
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.red.shade200,
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      children: [
        // Ikon darurat di dalam lingkaran putih transparan
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white24,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.emergency, color: Colors.white, size: 32),
        ),
        SizedBox(width: 14),
        // Expanded mencegah overflow saat layar sempit
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CALL CENTER SIAGA 112',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Siaga 24 Jam Nonstop Kota Bandung',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// Banner peringatan cuaca dengan badge status mengambang
Widget buildStatusBanner() {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.amber.shade300),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.orange.shade800,
              size: 28,
            ),
            SizedBox(width: 12),
            // Expanded agar teks panjang word-wrap rapi
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Peringatan BMKG Bandung Raya',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.orange.shade900,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Potensi hujan lebat disertai petir di wilayah Bandung Raya.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange.shade900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Badge status menembus batas atas banner
      Positioned(
        top: -10,
        right: 12,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red.shade700,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            'SIAGA 1',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    ],
  );
}

// Menu cepat 1 baris 2 kolom berbobot seimbang
Widget buildLayananMenu() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Layanan Utama Kedauratan',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey[800],
        ),
      ),
      SizedBox(height: 8),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: buildLayananCard(
              icon: Icons.medical_services,
              warna: Colors.teal,
              judul: 'Ambulans 119',
              deskripsi: 'Medis Darurat',
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: buildLayananCard(
              icon: Icons.fire_truck,
              warna: Colors.orange,
              judul: 'Damkar 113',
              deskripsi: 'Evakuasi Bencana',
            ),
          ),
        ],
      ),
    ],
  );
}

// Kartu layanan yang dapat dipakai ulang
Widget buildLayananCard({
  required IconData icon,
  required Color warna,
  required String judul,
  required String deskripsi,
}) {
  return Container(
    padding: EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: warna.withValues(alpha: 0.4)),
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
        Icon(icon, color: warna, size: 28),
        SizedBox(height: 12),
        Text(
          judul,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        SizedBox(height: 2),
        Text(
          deskripsi,
          style: TextStyle(fontSize: 11, color: Colors.blueGrey[600]),
        ),
      ],
    ),
  );
}

// Footer kontak posko dengan tombol aksi cepat
Widget buildPoskoCard() {
  return Container(
    padding: EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.red.shade100),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        Icon(Icons.location_on, color: Colors.red.shade700, size: 26),
        SizedBox(width: 10),
        // Expanded supaya alamat bisa membungkus baris tanpa overflow
        Expanded(
          child: Text(
            'Posko: Command Center Balai Kota Bandung',
            style: TextStyle(fontSize: 12, color: Colors.blueGrey[800]),
          ),
        ),
        SizedBox(width: 10),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade700,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            'PANGGIL 112',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}
