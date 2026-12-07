class VideoTransjakarta {
  final String judul;
  final String keterangan;
  final String sumber;
  final bool isStreaming;

  const VideoTransjakarta({
    required this.judul,
    required this.keterangan,
    required this.sumber,
    required this.isStreaming,
  });
}

const List<VideoTransjakarta> daftarVideoTransjakarta = [
  VideoTransjakarta(
    judul: 'Tata Cara Tap Kartu',
    keterangan: 'Panduan singkat untuk penumpang baru di gerbang halte.',
    sumber: 'assets/video/tap_kartu.mp4',
    isStreaming: false,
  ),
  VideoTransjakarta(
    judul: 'Kondisi Jalur Koridor 13',
    keterangan:
        'Dokumentasi di dalam bus Transjakarta dari Wikimedia Commons (CC BY 4.0).',
    sumber:
        'https://upload.wikimedia.org/wikipedia/commons/b/bf/'
        'Inside_TransJakarta_Corridor_13_bus.webm',
    isStreaming: true,
  ),
];
