import 'package:flutter/material.dart';

import '../models/layanan.dart';
import '../utils/tanggal.dart';

class TabRiwayat extends StatelessWidget {
  final List<Pengajuan> daftarPengajuan;
  final VoidCallback onBuatPengajuan;
  final ValueChanged<Pengajuan> onPilihPengajuan;

  const TabRiwayat({
    super.key,
    required this.daftarPengajuan,
    required this.onBuatPengajuan,
    required this.onPilihPengajuan,
  });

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

  Widget buildBadgeStatus(StatusPengajuan status) {
    final warna = warnaStatus(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.1),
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

  Widget buildItemRiwayat(Pengajuan pengajuan) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          onPilihPengajuan(pengajuan);
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      pengajuan.layanan.nama,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  buildBadgeStatus(pengajuan.status),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.confirmation_number_outlined,
                    size: 15,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    pengajuan.nomorTiket,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    formatTanggal(pengajuan.dibuatPada),
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Pemohon: ${pengajuan.namaWarga}',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (daftarPengajuan.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 76,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              const Text(
                'Belum Ada Pengajuan',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Pengajuan yang Anda kirim akan muncul di halaman ini.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onBuatPengajuan,
                icon: const Icon(Icons.add),
                label: const Text('Buat Pengajuan'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(
          '${daftarPengajuan.length} pengajuan tercatat',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        const SizedBox(height: 12),
        ...daftarPengajuan.map(buildItemRiwayat),
      ],
    );
  }
}
