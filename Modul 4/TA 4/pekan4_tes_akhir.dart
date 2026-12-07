import 'dart:io';

class Paket {
  String namaPengirim, tujuan;
  double beratKg;

  Paket(this.namaPengirim, this.tujuan, this.beratKg);

  double hitungOngkir() => 0;
}

class PaketReguler extends Paket {
  PaketReguler(super.namaPengirim, super.tujuan, super.beratKg);
  @override
  double hitungOngkir() {
    return ((beratKg * 10000));
  }
}

class PaketKilat extends Paket {
  PaketKilat(super.namaPengirim, super.tujuan, super.beratKg);
  @override
  double hitungOngkir() {
    return ((beratKg * 15000) + 5000);
  }
}

class AgenEkspedisi {
  List<Paket> daftarPaket = [];
  double _totalPendapatan = 0;

  double get totalPendapatan => _totalPendapatan;

  void terimaPaket(Paket p) {
    daftarPaket.add(p);
    _totalPendapatan += p.hitungOngkir();
    print("Paket tujuan ${p.tujuan} berhasil diterima agen!}");
  }
}

void main() {
  var agenPusat = AgenEkspedisi();
  while (true) {
    print("=== AGEN EKSPEDISI CEPATKIRIM ===");
    print("1. Terima Paket Reguler");
    print("2. Lihat Semua Paket");
    print("3. Lihat Total Pendapatan");
    print("4. Keluar");
    stdout.write("Pilih menu: (1-4) ");

    String pilihan = stdin.readLineSync() ?? "";

    if (pilihan == "1") {
      stdout.write("Nama Pengirim: ");
      String namaPengirim = stdin.readLineSync() ?? "";

      stdout.write("Tujuan: ");
      String tujuan = stdin.readLineSync() ?? "";

      stdout.write("Berat (kg): ");
      double beratKg = double.parse(stdin.readLineSync() ?? "0");

      stdout.write("Jenis Paket (1. Reguler, 2. Kilat): ");
      String jenisPaket = stdin.readLineSync() ?? "";

      if (jenisPaket == "1") {
        var p = PaketReguler(namaPengirim, tujuan, beratKg);
        agenPusat.terimaPaket(p);
      } else if (jenisPaket == "2") {
        var p = PaketKilat(namaPengirim, tujuan, beratKg);
        agenPusat.terimaPaket(p);
      } else {
        print("Pilihan layanan tidak valid.");
      }
    } else if (pilihan == "2") {
      print("=== Daftar Paket yang Masuk ===");
      for (var paket in agenPusat.daftarPaket) {
        print("Pengirim :  ${paket.namaPengirim} ke ${paket.tujuan}");
      }
    } else if (pilihan == "3") {
      print("Total Pendapatan : Rp ${agenPusat.totalPendapatan}");
    } else if (pilihan == "4") {
      print("Menutup sistem... Terima kasih!");
      break;
    } else {
      print("Menu tidak tersedia.");
    }
  }
}
