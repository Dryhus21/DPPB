class PegawaiRS {
  String nama, idPegawai;
  PegawaiRS(this.nama, this.idPegawai);

  void info() => print("Pegawai : $nama (ID: $idPegawai)");
}

class Dokter extends PegawaiRS {
  String spesialisasi;

  Dokter(super.nama, super.idPegawai, this.spesialisasi);
}

class Perawat extends PegawaiRS {
  String shiftJaga;

  Perawat(super.nama, super.idPegawai, this.shiftJaga);
}

void main() {
  var dokter1 = Dokter("DR.Dryhus", "707012530010", "Orthopedi");
  dokter1.info();

  var perawat1 = Perawat("Fariza", "707012500009", "10 Malam");
  perawat1.info();
}

// Kesimpulan: pewarisan membuat Dokter dan Perawat mewarisi nama, id, dan info()
// dari PegawaiRS, cukup menambah atribut khusus masing-masing.
