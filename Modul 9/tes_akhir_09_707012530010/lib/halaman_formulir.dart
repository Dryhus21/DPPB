import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/layanan.dart';
import 'utils/tanggal.dart';

class HalamanFormulir extends StatefulWidget {
  final JenisLayanan layanan;

  const HalamanFormulir({super.key, required this.layanan});

  @override
  State<HalamanFormulir> createState() {
    return _HalamanFormulirState();
  }
}

class _HalamanFormulirState extends State<HalamanFormulir> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController keperluanController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    nikController.dispose();
    alamatController.dispose();
    keperluanController.dispose();
    super.dispose();
  }

  void kirimPengajuan() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final sekarang = DateTime.now();
    final tanggal =
        '${sekarang.year}${duaDigit(sekarang.month)}${duaDigit(sekarang.day)}';
    final urutan =
        (sekarang.millisecondsSinceEpoch % 1000).toString().padLeft(3, '0');
    final nomorTiket = 'PJM-$tanggal-$urutan';

    final pengajuan = Pengajuan(
      nomorTiket: nomorTiket,
      layanan: widget.layanan,
      namaWarga: namaController.text.trim(),
      nik: nikController.text.trim(),
      alamat: alamatController.text.trim(),
      keperluan: keperluanController.text.trim(),
      dibuatPada: sekarang,
      status: StatusPengajuan.menunggu,
    );

    Navigator.pop(context, pengajuan);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Formulir Pengajuan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.layanan.warna.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: widget.layanan.warna.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: widget.layanan.warna.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        widget.layanan.ikon,
                        color: widget.layanan.warna,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.layanan.nama,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Estimasi ${widget.layanan.estimasiHari} hari kerja',
                            style: TextStyle(
                              color: widget.layanan.warna,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Data Pemohon',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: namaController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama lengkap wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: nikController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                ],
                decoration: const InputDecoration(
                  labelText: 'NIK',
                  hintText: '16 digit angka',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (value) {
                  if (value == null || value.length != 16) {
                    return 'NIK harus terdiri dari 16 digit';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: alamatController,
                textInputAction: TextInputAction.next,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Alamat Lengkap',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on_outlined),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Alamat wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: keperluanController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Keperluan Pengajuan',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.edit_note),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Keperluan wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Dokumen Pendukung',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Bawa dokumen berikut saat pengambilan surat.',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              ...widget.layanan.syarat.map((syarat) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 18,
                        color: widget.layanan.warna,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          syarat,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: kirimPengajuan,
                  icon: const Icon(Icons.send_outlined),
                  label: const Text('Kirim Pengajuan'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
