import 'package:flutter/material.dart';
import '../models/laporan_pju.dart';
import '../utils/tanggal.dart';
import '../widgets/formulir_aduan.dart';
import '../widgets/kartu_laporan.dart';

const List<String> daftarKecamatan = [
  'Coblong',
  'Sukasari',
  'Lengkong',
  'Sumur Bandung',
  'Buahbatu',
];

class HalamanAduan extends StatefulWidget {
  const HalamanAduan({super.key});

  @override
  State<HalamanAduan> createState() => _HalamanAduanState();
}

class _HalamanAduanState extends State<HalamanAduan> {
  final _formKey = GlobalKey<FormState>();
  final _alamatController = TextEditingController();
  final List<LaporanPju> _daftarLaporan = [];

  String? _kecamatan;
  DateTime? _tanggalKejadian;
  int _nomorUrut = 0;

  @override
  void dispose() {
    _alamatController.dispose();
    super.dispose();
  }

  Future<void> _bukaPilihanKecamatan() async {
    final hasil = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.45,
          minChildSize: 0.3,
          maxChildSize: 0.85,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                Text(
                  'Pilih Kecamatan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Wilayah Kota Bandung',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                SizedBox(height: 12),
                for (final kecamatan in daftarKecamatan)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(backgroundColor: Color(0xFFDBEAFE), child: Icon(Icons.location_city, color: Color(0xFF1E40AF))),
                    title: Text('Kecamatan $kecamatan'),
                    trailing: Icon(Icons.chevron_right),
                    onTap: () => Navigator.pop(context, kecamatan),
                  ),
              ],
            );
          },
        );
      },
    );

    if (hasil != null && mounted) {
      setState(() {
        _kecamatan = hasil;
      });
    }
  }

  Future<void> _pilihTanggalKejadian() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggalKejadian ?? sekarang,
      firstDate: sekarang.subtract(Duration(days: 30)),
      lastDate: sekarang,
      helpText: 'Pilih tanggal mulai padam',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (hasil != null && mounted) {
      setState(() {
        _tanggalKejadian = hasil;
      });
    }
  }

  Future<bool?> _tampilkanDialogKonfirmasi() {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Konfirmasi Pengiriman'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pastikan data aduan sudah benar sebelum dikirim ke Dinas Perhubungan.',
              ),
              SizedBox(height: 12),
              _RingkasanBaris(
                label: 'Alamat',
                nilai: _alamatController.text.trim(),
              ),
              _RingkasanBaris(label: 'Kecamatan', nilai: _kecamatan ?? '-'),
              _RingkasanBaris(
                label: 'Tanggal padam',
                nilai: _tanggalKejadian != null
                    ? formatTanggal(_tanggalKejadian!)
                    : '-',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('BATAL'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('KIRIM ADUAN'),
            ),
          ],
        );
      },
    );
  }

  void _tampilkanSnackBarSukses(LaporanPju laporan) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Aduan terkirim. Nomor tiket ${laporan.nomorTiket}'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 5),
        persist: false,
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: Colors.amberAccent,
          onPressed: () => _batalkanTiket(laporan),
        ),
      ),
    );
  }

  Future<void> _kirimAduan() async {
    final formValid = _formKey.currentState?.validate() ?? false;
    if (!formValid || _kecamatan == null || _tanggalKejadian == null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lengkapi alamat, kecamatan, dan tanggal kejadian.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final disetujui = await _tampilkanDialogKonfirmasi();
    if (disetujui != true || !mounted) {
      return;
    }

    _nomorUrut++;
    final laporan = LaporanPju(
      nomorTiket: 'PJU-BDG-${_nomorUrut.toString().padLeft(3, '0')}',
      alamat: _alamatController.text.trim(),
      kecamatan: _kecamatan!,
      tanggalKejadian: _tanggalKejadian!,
      dibuatPada: DateTime.now(),
    );

    setState(() {
      _daftarLaporan.insert(0, laporan);
      _alamatController.clear();
      _kecamatan = null;
      _tanggalKejadian = null;
    });

    _tampilkanSnackBarSukses(laporan);
  }

  void _batalkanTiket(LaporanPju laporan) {
    if (!laporan.isAktif) {
      return;
    }

    setState(() {
      laporan.status = StatusLaporan.dibatalkan;
    });

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Tiket ${laporan.nomorTiket} dibatalkan.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _konfirmasiBatalTiket(LaporanPju laporan) async {
    final hasil = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Batalkan Laporan?'),
          content: Text(
            'Laporan ${laporan.nomorTiket} untuk Kecamatan ${laporan.kecamatan} akan ditandai dibatalkan.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('TIDAK'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('YA, BATALKAN'),
            ),
          ],
        );
      },
    );

    if (hasil == true && mounted) {
      _batalkanTiket(laporan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final jumlahAktif = _daftarLaporan
        .where((laporan) => laporan.isAktif)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Aduan PJU Kota Bandung'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _BannerAduan(),
          SizedBox(height: 16),
          FormulirAduan(
            formKey: _formKey,
            alamatController: _alamatController,
            kecamatan: _kecamatan,
            tanggalKejadian: _tanggalKejadian,
            onPilihKecamatan: _bukaPilihanKecamatan,
            onPilihTanggal: _pilihTanggalKejadian,
            onKirim: _kirimAduan,
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Laporan Aduan Saya',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFDBEAFE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$jumlahAktif aktif',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E40AF),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          DaftarLaporan(
            daftarLaporan: _daftarLaporan,
            onBatalkan: _konfirmasiBatalTiket,
          ),
        ],
      ),
    );
  }
}

class _BannerAduan extends StatelessWidget {
  const _BannerAduan();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.lightbulb,
              color: Color(0xFFFBBF24),
              size: 32,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dinas Perhubungan Kota Bandung',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Laporkan lampu jalan yang padam agar teknisi segera turun ke lokasi.',
                  style: TextStyle(color: Color(0xFFDBEAFE), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingkasanBaris extends StatelessWidget {
  final String label;
  final String nilai;

  const _RingkasanBaris({required this.label, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
