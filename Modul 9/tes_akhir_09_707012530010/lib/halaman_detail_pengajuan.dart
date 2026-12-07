import 'package:flutter/material.dart';

import 'models/layanan.dart';
import 'utils/tanggal.dart';

class HalamanDetailPengajuan extends StatelessWidget {
  final Pengajuan? pengajuan;

  const HalamanDetailPengajuan({super.key, this.pengajuan});

  Pengajuan ambilDataPengajuan(BuildContext context) {
    if (pengajuan != null) {
      return pengajuan!;
    }
    return ModalRoute.of(context)!.settings.arguments as Pengajuan;
  }

  Color warnaStatus(StatusPengajuan status) {
    switch (status) {
      case StatusPengajuan.menunggu:
        return const Color(0xFFB45309);
      case StatusPengajuan.diproses:
        return const Color(0xFF0B5394);
      case StatusPengajuan.selesai:
        return const Color(0xFF0F766E);
    }
  }

  int tahapAktif(StatusPengajuan status) {
    switch (status) {
      case StatusPengajuan.menunggu:
        return 0;
      case StatusPengajuan.diproses:
        return 1;
      case StatusPengajuan.selesai:
        return 2;
    }
  }

  Widget buildBadgeStatus(StatusPengajuan status) {
    final warna = warnaStatus(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: warna,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget buildBarisData(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12.5),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: const TextStyle(fontSize: 13.5, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLangkah(
    int indeks,
    int tahapAktif,
    String judul,
    String keterangan,
  ) {
    final aktif = indeks <= tahapAktif;
    final warna = aktif ? const Color(0xFF0B5394) : Colors.grey.shade400;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: aktif ? warna : Colors.white,
                border: Border.all(color: warna),
                shape: BoxShape.circle,
              ),
              child: Icon(
                aktif ? Icons.check : Icons.circle,
                size: 14,
                color: aktif ? Colors.white : warna,
              ),
            ),
            if (indeks < 2)
              Container(
                width: 2,
                height: 36,
                color: aktif
                    ? warna.withValues(alpha: 0.35)
                    : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                    color: aktif ? Colors.black87 : Colors.grey.shade500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  keterangan,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildKartu({required Widget child}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = ambilDataPengajuan(context);
    final tahap = tahapAktif(data.status);
    final warna = warnaStatus(data.status);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Pengajuan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: warna.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: warna.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: warna.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(data.layanan.ikon, color: warna),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.nomorTiket,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            data.layanan.nama,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                buildBadgeStatus(data.status),
              ],
            ),
          ),
          buildKartu(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Data Pemohon',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                buildBarisData('Nama', data.namaWarga),
                buildBarisData('NIK', data.nik),
                buildBarisData('Alamat', data.alamat),
                buildBarisData('Keperluan', data.keperluan),
                buildBarisData('Diajukan', formatTanggal(data.dibuatPada)),
              ],
            ),
          ),
          buildKartu(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Progres Pengajuan',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                buildLangkah(
                  0,
                  tahap,
                  'Pengajuan diterima',
                  'Tiket dibuat pada ${formatTanggal(data.dibuatPada)}',
                ),
                buildLangkah(
                  1,
                  tahap,
                  'Verifikasi berkas',
                  'Petugas kelurahan memeriksa kelengkapan dokumen',
                ),
                buildLangkah(
                  2,
                  tahap,
                  'Surat selesai',
                  'Estimasi selesai ${formatTanggal(data.estimasiSelesai)}',
                ),
              ],
            ),
          ),
          buildKartu(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dokumen Pendukung',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...data.layanan.syarat.map((syarat) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.description_outlined,
                          size: 17,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            syarat,
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 4),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Kembali'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
