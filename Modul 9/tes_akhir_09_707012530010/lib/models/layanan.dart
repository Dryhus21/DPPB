import 'package:flutter/material.dart';

class JenisLayanan {
  final String kode;
  final String nama;
  final String deskripsi;
  final IconData ikon;
  final Color warna;
  final int estimasiHari;
  final List<String> syarat;

  const JenisLayanan({
    required this.kode,
    required this.nama,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
    required this.estimasiHari,
    required this.syarat,
  });
}

enum StatusPengajuan {
  menunggu('Menunggu Verifikasi'),
  diproses('Sedang Diproses'),
  selesai('Selesai');

  const StatusPengajuan(this.label);

  final String label;
}

class Pengajuan {
  final String nomorTiket;
  final JenisLayanan layanan;
  final String namaWarga;
  final String nik;
  final String alamat;
  final String keperluan;
  final DateTime dibuatPada;
  final StatusPengajuan status;

  const Pengajuan({
    required this.nomorTiket,
    required this.layanan,
    required this.namaWarga,
    required this.nik,
    required this.alamat,
    required this.keperluan,
    required this.dibuatPada,
    required this.status,
  });

  DateTime get estimasiSelesai {
    return dibuatPada.add(Duration(days: layanan.estimasiHari));
  }
}
