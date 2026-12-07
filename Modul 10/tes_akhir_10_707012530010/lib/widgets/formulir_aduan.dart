import 'package:flutter/material.dart';
import '../utils/tanggal.dart';

class FormulirAduan extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController alamatController;
  final String? kecamatan;
  final DateTime? tanggalKejadian;
  final VoidCallback onPilihKecamatan;
  final VoidCallback onPilihTanggal;
  final VoidCallback onKirim;

  const FormulirAduan({
    super.key,
    required this.formKey,
    required this.alamatController,
    required this.kecamatan,
    required this.tanggalKejadian,
    required this.onPilihKecamatan,
    required this.onPilihTanggal,
    required this.onKirim,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Formulir Aduan PJU',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                'Isi titik lampu yang padam beserta wilayah dan tanggalnya.',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: alamatController,
                maxLines: 2,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: 'Alamat titik lampu',
                  hintText: 'Contoh: Jl. Ir. H. Juanda No. 12',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Alamat wajib diisi';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              _BarisPilihan(
                ikon: Icons.location_city,
                judul: 'Wilayah Kecamatan',
                nilai: kecamatan ?? 'Belum dipilih',
                terisi: kecamatan != null,
                onPressed: onPilihKecamatan,
              ),
              Divider(height: 24),
              _BarisPilihan(
                ikon: Icons.event_outlined,
                judul: 'Tanggal Mulai Padam',
                nilai: tanggalKejadian != null
                    ? formatTanggal(tanggalKejadian!)
                    : 'Belum dipilih',
                terisi: tanggalKejadian != null,
                onPressed: onPilihTanggal,
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onKirim,
                  icon: Icon(Icons.send),
                  label: Text('Kirim Aduan'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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

class _BarisPilihan extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String nilai;
  final bool terisi;
  final VoidCallback onPressed;

  const _BarisPilihan({
    required this.ikon,
    required this.judul,
    required this.nilai,
    required this.terisi,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Color(0xFFDBEAFE),
          child: Icon(ikon, color: Color(0xFF1E40AF)),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                judul,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              SizedBox(height: 2),
              Text(
                nilai,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: terisi ? Color(0xFF1E3A8A) : Colors.grey.shade800,
                ),
              ),
            ],
          ),
        ),
        OutlinedButton(
          onPressed: onPressed,
          child: Text('Pilih'),
        ),
      ],
    );
  }
}
