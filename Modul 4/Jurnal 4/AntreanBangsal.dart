class Pasien {
  String nama;
  Pasien(this.nama);
}

class RuangTunggu {
  String namaRuangan;
  RuangTunggu(this.namaRuangan);
  List<Pasien> daftarAntrean = [];

  void tambahPasien(Pasien pasienBaru) {
    daftarAntrean.add(pasienBaru);
    print("Pasien ${pasienBaru.nama} masuk ke antrean ${namaRuangan}");
  }
}

void main() {
  var pasien1 = Pasien("Davin");
  var pasien2 = Pasien("Ridho");

  var poliGigi = RuangTunggu("Poli Gigi");
  poliGigi.tambahPasien(pasien1);
  poliGigi.tambahPasien(pasien2);
}

// Kesimpulan: list daftarAntrean dipakai untuk menyimpan objek Pasien,
// sehingga satu ruang tunggu bisa menampung banyak pasien sekaligus.
