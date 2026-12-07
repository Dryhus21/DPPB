import 'package:flutter/material.dart';

import '../models/sentra_model.dart';

// Empat klaster unggulan yang ditampilkan di grid 2 kolom.
final List<KlasterModel> klasterUnggulan = [
  KlasterModel(
    nama: 'Sepatu & Kulit',
    kawasan: 'Kawasan Cibaduyut',
    ikon: Icons.hiking,
    warna: Colors.brown,
    jumlahUkm: 512,
  ),
  KlasterModel(
    nama: 'Tekstil & Rajut',
    kawasan: 'Kawasan Binong Jati',
    ikon: Icons.checkroom,
    warna: Colors.teal,
    jumlahUkm: 286,
  ),
  KlasterModel(
    nama: 'Sablon & Kaos',
    kawasan: 'Kawasan Suci / Surapati',
    ikon: Icons.dry_cleaning,
    warna: Colors.indigo,
    jumlahUkm: 174,
  ),
  KlasterModel(
    nama: 'Kuliner Olahan',
    kawasan: 'Kawasan Pasirkoja',
    ikon: Icons.restaurant,
    warna: Colors.deepOrange,
    jumlahUkm: 398,
  ),
];

// Data mentah direktori sentra. Key mengikuti spesifikasi modul, lalu
// dipetakan ke SentraModel agar kode tampilan tetap rapi.
final List<Map<String, dynamic>> dataSentra = [
  {
    'nama': 'Sentra Sepatu Cibaduyut',
    'kawasan': 'Jl. Cibaduyut Raya, Bojongloa Kidul',
    'jumlahPerajin': 320,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '08.00 - 17.00',
  },
  {
    'nama': 'Sentra Rajut Binong Jati',
    'kawasan': 'Jl. Binong Jati, Batununggal',
    'jumlahPerajin': 145,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '07.30 - 16.30',
  },
  {
    'nama': 'Sentra Kaos Suci',
    'kawasan': 'Jl. Suci, Kiara Condong',
    'jumlahPerajin': 98,
    'statusBinaan': 'Binaan Baru',
    'jamBuka': '09.00 - 18.00',
  },
  {
    'nama': 'Sentra Kuliner Pasirkoja',
    'kawasan': 'Jl. Pasirkoja, Bojongloa Kaler',
    'jumlahPerajin': 210,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '06.00 - 20.00',
  },
  {
    'nama': 'Sentra Tas Cibaduyut',
    'kawasan': 'Jl. Cibaduyut, Bojongloa Kidul',
    'jumlahPerajin': 76,
    'statusBinaan': 'Binaan Baru',
    'jamBuka': '08.00 - 17.00',
  },
];
