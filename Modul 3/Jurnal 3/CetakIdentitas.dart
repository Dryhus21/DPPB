class Warga {
  String? nik, nama;

  void data() {
    print("=== DATA WARGA BARU ===");
    print("Nama Warga : ${nama}");
    print("Nomor NIk : ${nik}");
  }
}

void main() {
  Warga warga1 = Warga();

  warga1.nik = "3270123456789";
  warga1.nama = "Asep Surasep";

  warga1.data();
}
// Kesimpulan: class Warga dapat dibuat tanpa constructor, lalu atribut
// diisi satu per satu setelah objek diinstansiasi.
