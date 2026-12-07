class Warga {
  String? Nama;
  String? NIK;
  int? umur;

  Warga({required this.NIK, required this.Nama, required this.umur});

  tampilkanInfo() {
    print("Nama : $Nama, NIK : $NIK, Umur : $umur tahun");
  }
}

void main() {
  Warga warga1 = Warga(NIK: "3270123456789", Nama: "Asep Surasep", umur: 45);

  Warga warga2 = Warga(
    umur: 21,
    Nama: "Dryhus Dzacky D.S",
    NIK: "127121210208002",
  );
  Warga warga3 = Warga(
    umur: 100,
    Nama: "Andhika Yuridhuy",
    NIK: "362865326589681",
  );

  print("=== DATA WARGA TERDAFTAR ===");
  warga1.tampilkanInfo();
  warga2.tampilkanInfo();
  warga3.tampilkanInfo();
}

// Kesimpulan: Named parameter membuat urutan argumen tidak berpengaruh,
// sehingga data tetap masuk ke atribut yang benar.
