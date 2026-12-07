class HalteTransjakarta {
  final String nama;
  final String kode;
  final String keterangan;
  final String pathAudio;

  const HalteTransjakarta({
    required this.nama,
    required this.kode,
    required this.keterangan,
    required this.pathAudio,
  });
}

const List<HalteTransjakarta> daftarHalte = [
  HalteTransjakarta(
    nama: 'Halte Blok M',
    kode: 'H01',
    keterangan: 'Titik awal Koridor 1 menuju Kota',
    pathAudio: 'audio/pengumuman_blok_m.mp3',
  ),
  HalteTransjakarta(
    nama: 'Halte Bundaran HI',
    kode: 'H02',
    keterangan: 'Pusat kawasan bisnis dan perbelanjaan',
    pathAudio: 'audio/pengumuman_bundaran_hi.mp3',
  ),
  HalteTransjakarta(
    nama: 'Halte Dukuh Atas',
    kode: 'H03',
    keterangan: 'Transit menuju LRT dan KRL',
    pathAudio: 'audio/pengumuman_dukuh_atas.mp3',
  ),
  HalteTransjakarta(
    nama: 'Halte Monas',
    kode: 'H04',
    keterangan: 'Akses Monumen Nasional dan Stasiun Kota',
    pathAudio: 'audio/pengumuman_monas.mp3',
  ),
];
