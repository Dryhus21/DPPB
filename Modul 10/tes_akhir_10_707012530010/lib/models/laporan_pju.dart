enum StatusLaporan { aktif, dibatalkan }

class LaporanPju {
  final String nomorTiket;
  final String alamat;
  final String kecamatan;
  final DateTime tanggalKejadian;
  final DateTime dibuatPada;
  StatusLaporan status;

  LaporanPju({
    required this.nomorTiket,
    required this.alamat,
    required this.kecamatan,
    required this.tanggalKejadian,
    required this.dibuatPada,
    this.status = StatusLaporan.aktif,
  });

  bool get isAktif => status == StatusLaporan.aktif;
}
