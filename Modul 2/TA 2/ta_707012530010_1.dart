import 'dart:collection';

String cekPrioritas(String jenisKerusakan) {
  if (jenisKerusakan == "Listrik Mati") {
    return "Prioritas Tinggi (1 Hari)";
  } else {
    return "Prioritas Normal (3 Hari)";
  }
}

void validasiLaporan(String deskripsi) {
  if (deskripsi.length < 10) {
    throw Exception("Deskripsi terlalu singkat!");
  }
  print("Laporan '$deskripsi' berhasil divalidasi dan masuk ke sistem.");
}

void main() {
  String? namaPelapor;
  String namaTampil = namaPelapor ?? "Mahasiswa Anonim";
  print("Pelapor: $namaTampil");

  Queue<String> antrianPelapor = Queue<String>();
  antrianPelapor.add("Andi");
  antrianPelapor.add("Budi");
  antrianPelapor.add("Citra");
  print("Antrian awal: $antrianPelapor");

  antrianPelapor.removeFirst();
  print("Pelapor pertama selesai diproses. Antrian saat ini: $antrianPelapor");

  print(cekPrioritas("Listrik Mati"));
  print(cekPrioritas("AC Mati"));

  try {
    validasiLaporan("AC mati");
  } catch (e) {
    print("Gagal memproses laporan: $e");
  }
}

// kesimpulan: Program ini menyatukan empat materi sekaligus dalam satu simulasi backend pelaporan kerusakan fasilitas kampus.
// Null Safety menjaga nama pelapor agar tidak pernah tampil sebagai null lewat operator ??.
// Queue menerapkan prinsip First In, First Out sehingga pelapor yang datang lebih dulu dilayani lebih dulu.
// Fungsi cekPrioritas menentukan urgensi penanganan berdasarkan jenis kerusakan menggunakan if-else.
// Terakhir, validasiLaporan memastikan deskripsi laporan minimal 10 karakter dan melempar Exception jika tidak memenuhi,
// lalu blok try-catch di main menangkap error tersebut agar program tetap berjalan tanpa crash.
