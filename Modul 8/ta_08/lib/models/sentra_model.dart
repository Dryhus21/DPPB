import 'package:flutter/material.dart';

// Model untuk satu klaster unggulan. isi kartu grid: ikon, nama, jumlah UKM.
class KlasterModel {
  final String nama;
  final String kawasan;
  final IconData ikon;
  final Color warna;
  final int jumlahUkm;

  KlasterModel({
    required this.nama,
    required this.kawasan,
    required this.ikon,
    required this.warna,
    required this.jumlahUkm,
  });
}

// Model satu unit sentra binaan. Dibangun dari Map hasil dataSentra.
class SentraModel {
  final String nama;
  final String kawasan;
  final int jumlahPerajin;
  final String statusBinaan;
  final String jamBuka;

  SentraModel({
    required this.nama,
    required this.kawasan,
    required this.jumlahPerajin,
    required this.statusBinaan,
    required this.jamBuka,
  });

  factory SentraModel.fromMap(Map<String, dynamic> map) {
    return SentraModel(
      nama: map['nama'] as String,
      kawasan: map['kawasan'] as String,
      jumlahPerajin: map['jumlahPerajin'] as int,
      statusBinaan: map['statusBinaan'] as String,
      jamBuka: map['jamBuka'] as String,
    );
  }

  bool get isBinaanMandiri => statusBinaan == 'Binaan Mandiri';
}
