import 'package:flutter/material.dart';

import '../models/layanan.dart';

const List<JenisLayanan> daftarLayanan = [
  JenisLayanan(
    kode: 'SPD',
    nama: 'Surat Pengantar Domisili',
    deskripsi: 'Keterangan tempat tinggal untuk keperluan administrasi.',
    ikon: Icons.home_work_outlined,
    warna: Color(0xFF0B5394),
    estimasiHari: 1,
    syarat: [
      'Fotokopi KTP pemohon',
      'Fotokopi Kartu Keluarga',
      'Surat pengantar RT/RW',
    ],
  ),
  JenisLayanan(
    kode: 'SKU',
    nama: 'Surat Keterangan Usaha UMKM',
    deskripsi: 'Legalitas usaha mikro untuk pengajuan bantuan dan perizinan.',
    ikon: Icons.storefront_outlined,
    warna: Color(0xFF0F766E),
    estimasiHari: 2,
    syarat: [
      'Fotokopi KTP dan Kartu Keluarga',
      'Foto tempat usaha',
      'Surat pengantar RT/RW',
    ],
  ),
  JenisLayanan(
    kode: 'RJK',
    nama: 'Rekomendasi Jamkesda',
    deskripsi: 'Rekomendasi jaminan kesehatan daerah bagi warga kurang mampu.',
    ikon: Icons.local_hospital_outlined,
    warna: Color(0xFFB45309),
    estimasiHari: 3,
    syarat: [
      'Fotokopi KTP dan Kartu Keluarga',
      'Surat keterangan tidak mampu',
      'Surat pengantar RT/RW',
    ],
  ),
  JenisLayanan(
    kode: 'SPN',
    nama: 'Surat Pengantar Nikah',
    deskripsi: 'Pengantar pencatatan pernikahan ke KUA setempat.',
    ikon: Icons.favorite_outline,
    warna: Color(0xFF9D174D),
    estimasiHari: 2,
    syarat: [
      'Fotokopi KTP dan Kartu Keluarga',
      'Fotokopi akta kelahiran',
      'Pas foto ukuran 2x3 dan 4x6',
    ],
  ),
];
