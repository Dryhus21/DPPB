import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Pekan6TesAkhir(),
  ));
}

class Pekan6TesAkhir extends StatelessWidget {
  const Pekan6TesAkhir({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            HeaderWisata(),
            Expanded(child: TiketKuota()),
          ],
        ),
      ),
    );
  }
}

class HeaderWisata extends StatelessWidget {
  const HeaderWisata({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      decoration: const BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.0),
          bottomRight: Radius.circular(24.0),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.park, color: Colors.white, size: 28.0),
              SizedBox(width: 8.0),
              Expanded(
                child: Text(
                  'Taman Wisata Hutan Raya',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.0),
          Row(
            children: [
              Icon(Icons.schedule, color: Colors.white70, size: 16.0),
              SizedBox(width: 6.0),
              Text(
                'Buka: 07.00 - 17.00 WIB',
                style: TextStyle(color: Colors.white70, fontSize: 14.0),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TiketKuota extends StatefulWidget {
  const TiketKuota({super.key});

  @override
  State<TiketKuota> createState() => _TiketKuotaState();
}

class _TiketKuotaState extends State<TiketKuota> {
  int kuotaTersedia = 10;
  int pengunjungMasuk = 0;
  bool isGerbangTerkunci = false;

  void _masuk() {
    if (kuotaTersedia == 0 || isGerbangTerkunci) return;

    setState(() {
      kuotaTersedia--;
      pengunjungMasuk++;

      if (kuotaTersedia == 0) {
        isGerbangTerkunci = true;
      }
    });
  }

  void _toggleKunciGerbang() {
    setState(() {
      isGerbangTerkunci = !isGerbangTerkunci;
    });
  }

  void _resetHarian() {
    setState(() {
      kuotaTersedia = 10;
      pengunjungMasuk = 0;
      isGerbangTerkunci = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool gerbangTerkunci = isGerbangTerkunci;
    final Color warnaGerbang = gerbangTerkunci ? Colors.red : Colors.green;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            decoration: BoxDecoration(
              color: warnaGerbang.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: warnaGerbang, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  gerbangTerkunci ? Icons.lock : Icons.lock_open,
                  color: warnaGerbang,
                ),
                const SizedBox(width: 8.0),
                Text(
                  gerbangTerkunci ? 'GERBANG TERKUNCI' : 'GERBANG DIBUKA',
                  style: TextStyle(
                    color: warnaGerbang,
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20.0),
          Row(
            children: [
              Expanded(
                child: _KartuInformasi(
                  judul: 'Sisa Kuota',
                  nilai: '$kuotaTersedia',
                  satuan: 'tiket',
                  ikon: Icons.confirmation_number,
                  warna: Colors.orange,
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: _KartuInformasi(
                  judul: 'Pengunjung Masuk',
                  nilai: '$pengunjungMasuk',
                  satuan: 'orang',
                  ikon: Icons.groups,
                  warna: Colors.indigo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24.0),
          ElevatedButton.icon(
            onPressed: (kuotaTersedia == 0 || gerbangTerkunci) ? null : _masuk,
            icon: const Icon(Icons.local_activity),
            label: const Text('Tap Masuk / Beli Tiket'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
            ),
          ),
          const SizedBox(height: 12.0),
          OutlinedButton.icon(
            onPressed: _toggleKunciGerbang,
            icon: Icon(gerbangTerkunci ? Icons.lock_open : Icons.lock),
            label: Text(
              gerbangTerkunci ? 'Buka Gerbang Darurat' : 'Kunci Gerbang Darurat',
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
            ),
          ),
          const SizedBox(height: 12.0),
          TextButton.icon(
            onPressed: _resetHarian,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset Kuota Harian'),
          ),
          const SizedBox(height: 8.0),
          Text(
            kuotaTersedia == 0
                ? 'Kuota tiket hari ini sudah habis.'
                : 'Tersisa $kuotaTersedia tiket untuk hari ini.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _KartuInformasi extends StatelessWidget {
  const _KartuInformasi({
    required this.judul,
    required this.nilai,
    required this.satuan,
    required this.ikon,
    required this.warna,
  });

  final String judul;
  final String nilai;
  final String satuan;
  final IconData ikon;
  final Color warna;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: warna.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, color: warna),
          const SizedBox(height: 12.0),
          Text(
            judul,
            style: TextStyle(fontSize: 13.0, color: Colors.grey.shade700),
          ),
          const SizedBox(height: 4.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                nilai,
                style: TextStyle(
                  fontSize: 32.0,
                  fontWeight: FontWeight.bold,
                  color: warna,
                ),
              ),
              const SizedBox(width: 4.0),
              Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Text(satuan, style: const TextStyle(fontSize: 13.0)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
