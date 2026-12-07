class Warga {
  String? Nama;
  String? NIK;
  int? umur;

  Warga(this.NIK, this.Nama, this.umur);

  void tampilkanInfo() {
    print("Nama: $Nama, NIK: $NIK, Umur: $umur");
  }
}

void main() {
  Warga warga1 = Warga("3270123456789", "Asep Surasep", 45);

  Warga warga2 = Warga("1271212102080091", "Dryhus Dzacky D.S", 21);
  Warga warga3 = Warga("3897298730730921", "Ridho Kayang", 50);

  print("=== DATA WARGA TERDAFTAR ===");
  warga1.tampilkanInfo();
  warga2.tampilkanInfo();
  warga3.tampilkanInfo();
}

// Kesimpulan: Constructor mempersingkat pembuatan objek karena data langsung
// diisi saat instansiasi, sehingga lebih cepat dan ringkas.
