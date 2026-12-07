class LogRekamMedis {
  void catat() => print("Menulis log perkembangan detak jantung pasien...");
}

class KamarInap {
  String nomorKamar;

  late LogRekamMedis logHarian;
  KamarInap(this.nomorKamar) {
    logHarian = LogRekamMedis();
    print("Kamar $nomorKamar diaktifkan. Buku rekam medis otomatis dibuat");
  }

  void kunjunganDokter() {
    print("\nDokter Mengunjungi Kamar $nomorKamar");
    logHarian.catat();
  }
}

void main() {
  var kamar202 = KamarInap("202");
  kamar202.kunjunganDokter();
}

// Kesimpulan: late memungkinkan objek LogRekamMedis dibuat di dalam konstruktor,
// jadi tiap kamar punya buku rekam medis sendiri tanpa harus diisi saat deklarasi.
