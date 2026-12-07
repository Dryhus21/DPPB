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
    NIK: "1271212102080002",
    Nama: "Dryhus Dzacky D.S",
    umur: 21,
  );

  List<Warga> databaseWarga = [];
  databaseWarga.add(warga1);
  databaseWarga.add(warga2);

  databaseWarga.add(
    Warga(NIK: "1271212109030008", Nama: "Amallutfi", umur: 24),
  );
  databaseWarga.add(
    Warga(NIK: "1271212109030722", Nama: "Jimmuy Alkadruy", umur: 21),
  );
  databaseWarga.add(
    Warga(NIK: "1271212109030008", Nama: "Andhika Yuriduy", umur: 19),
  );

  print("=== DATABASE WARGA ===");
  print("Total penduduk terdaftar ${databaseWarga.length} orang");

  for (Warga w in databaseWarga) {
    w.tampilkanInfo();
  }
}

// Kesimpulan: List<Warga> berfungsi sebagai database terpusat, dan perulangan
// for memudahkan menampilkan seluruh data warga sekaligus.
