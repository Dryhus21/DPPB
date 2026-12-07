class PegawaiRS {
  String nama;
  PegawaiRS(this.nama);

  void bekerja() => print("$nama melakukan tugas rumah sakit");
}

class Dokter extends PegawaiRS {
  String spesialisasi;
  Dokter(super.nama, this.spesialisasi);

  @override
  void bekerja() =>
      print("$nama sedang memeriksa pasien di poli $spesialisasi");
}

class Perawat extends PegawaiRS {
  Perawat(super.nama);

  @override
  void bekerja() => print("$nama sedang berkeliling mengecek infus pasien");
}

void main() {
  var dokter1 = Dokter("dr.Dryhus,Sp.KK", "Sp.KK");
  dokter1.bekerja();

  var perawat1 = Perawat("Fariza");
  perawat1.bekerja();
}

// Kesimpulan: method bekerja() di-override tiap subclass, jadi pemanggilan yang
// sama menghasilkan perilaku berbeda sesuai jenis pegawai (polimorfisme).
