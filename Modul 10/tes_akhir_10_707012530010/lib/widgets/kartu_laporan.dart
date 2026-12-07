import 'package:flutter/material.dart';
import '../models/laporan_pju.dart';
import '../utils/tanggal.dart';

class DaftarLaporan extends StatelessWidget {
  final List<LaporanPju> daftarLaporan;
  final void Function(LaporanPju) onBatalkan;

  const DaftarLaporan({
    super.key,
    required this.daftarLaporan,
    required this.onBatalkan,
  });

  @override
  Widget build(BuildContext context) {
    if (daftarLaporan.isEmpty) {
      return _KondisiKosong();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: daftarLaporan.length,
      itemBuilder: (context, index) {
        final laporan = daftarLaporan[index];
        return _KartuLaporan(
          laporan: laporan,
          onBatalkan: () => onBatalkan(laporan),
        );
      },
    );
  }
}

class _KartuLaporan extends StatelessWidget {
  final LaporanPju laporan;
  final VoidCallback onBatalkan;

  const _KartuLaporan({required this.laporan, required this.onBatalkan});

  @override
  Widget build(BuildContext context) {
    final aktif = laporan.isAktif;

    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: aktif ? Color(0xFFFEF3C7) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.lightbulb,
                    color: aktif ? Color(0xFFB45309) : Colors.grey,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        laporan.nomorTiket,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'Dikirim ${formatTanggal(laporan.dibuatPada)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                _BadgeStatus(aktif: aktif),
              ],
            ),
            SizedBox(height: 12),
            _BarisInfo(ikon: Icons.place_outlined, teks: laporan.alamat),
            SizedBox(height: 6),
            _BarisInfo(
              ikon: Icons.location_city,
              teks: 'Kecamatan ${laporan.kecamatan}',
            ),
            SizedBox(height: 6),
            _BarisInfo(
              ikon: Icons.event_outlined,
              teks: 'Padam sejak ${formatTanggal(laporan.tanggalKejadian)}',
            ),
            if (aktif) ...[
              SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onBatalkan,
                  icon: Icon(Icons.cancel_outlined, size: 18),
                  label: Text('Batalkan Laporan'),
                  style: TextButton.styleFrom(
                    foregroundColor: Color(0xFFB91C1C),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BadgeStatus extends StatelessWidget {
  final bool aktif;

  const _BadgeStatus({required this.aktif});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: aktif ? Color(0xFFDCFCE7) : Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        aktif ? 'Aktif' : 'Dibatalkan',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: aktif ? Color(0xFF15803D) : Color(0xFFB91C1C),
        ),
      ),
    );
  }
}

class _BarisInfo extends StatelessWidget {
  final IconData ikon;
  final String teks;

  const _BarisInfo({required this.ikon, required this.teks});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(ikon, size: 16, color: Colors.grey.shade500),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            teks,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }
}

class _KondisiKosong extends StatelessWidget {
  const _KondisiKosong();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: Column(
          children: [
            Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade400),
            SizedBox(height: 12),
            Text(
              'Belum ada laporan aduan',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Laporan yang Anda kirim akan muncul di sini.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }
}
