class Warga {
  String? Nama;
  String? NIK;
  int? umur;
  String? statusBansos;

  Warga({required this.NIK, required this.Nama, required this.umur});

  void ajukanBansos(int pendapatan) {
    if (pendapatan <= 2500000) {
      statusBansos = "Disetujui";
    } else {
      statusBansos = "Ditolak";
      print("Sistem : Pengajuan $Nama DITOLAK (Pendapatan melebihi batas).");
    }
  }

  void tampilkanInfo() {
    print("Nama : $Nama, Status Bansos : $statusBansos");
  }
}

void main() {
  Warga warga1 = Warga(NIK: "3270123456789", Nama: "Asep Surasep", umur: 45);
  Warga warga2 = Warga(
    NIK: "1271212102080002",
    Nama: "Dryhus Dzacky D.S",
    umur: 21,
  );

  print("=== PENGAJUAN BANSOS ===");
  warga1.ajukanBansos(1500000);
  warga2.ajukanBansos(5000000);

  print("=== DATA AKHIR WARGA ===");
  warga1.tampilkanInfo();
  warga2.tampilkanInfo();
}

// Kesimpulan: Logika if di dalam method membuat status bansos ditentukan
// otomatis berdasarkan pendapatan tanpa campur tangan manual.
