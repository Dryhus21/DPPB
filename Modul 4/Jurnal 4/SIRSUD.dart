import 'dart:io';

class Pasien {
  String nama;

  int _umur;
  Pasien(this.nama, this._umur);

  int get bacaUmur => _umur;

  set ubahUmur(int nilai) {
    if (nilai >= 0) {
      _umur = nilai;
    } else {
      print("Error, umur tidak bisa negatif");
      _umur = 0;
    }
  }
}

void main() {
  print("=== PENDAFTARAN PASIEN RSUD");
  stdout.write("Masukkan nama pasien :");
  String inputNama = stdin.readLineSync() ?? "";
  stdout.write("Masukkan umur :");
  int inputUmur = int.parse(stdin.readLineSync() ?? "0");
  var pasienBaru = Pasien(inputNama, 0);

  pasienBaru.ubahUmur = inputUmur;
  print("\n=== DATA TERSIMPAN ===");
  print("Nama ${pasienBaru.nama},umur ${pasienBaru.bacaUmur} tahun");
}

// Kesimpulan: atribut privat (_umur) tetap bisa diakses lewat getter dan setter,
// sehingga nilai yang masuk dapat divalidasi sebelum disimpan.
