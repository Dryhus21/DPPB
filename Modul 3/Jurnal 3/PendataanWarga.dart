class Warga {
  String? Nama;
  String? NIK;
}

void main() {
  Warga warga1 = Warga();

  warga1.NIK = "32730123456789";
  warga1.Nama = "Asep Surasep";

  print("=== DATA WARGA BARU ===");
  print("Nama Warga : ${warga1.Nama}");
  print("Nomor NIK : ${warga1.NIK}");
}

//kesimpulan = Objek warga1 dibuat dari class Warga, lalu nilai NIK dan Nama
//diisi manual sebelum ditampilkan ke layar.
