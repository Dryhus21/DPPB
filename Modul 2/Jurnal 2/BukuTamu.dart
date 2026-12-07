void main (){
  String? namaMahasiswa;
  int? nimMahasiswa;

  String? namaTampil = namaMahasiswa ?? "Nama tidak tersedia";
  int? nimTampil = nimMahasiswa ?? 0;

  print("NIM : $nimTampil");
  print("Nama Mahasiswa : $namaTampil");
}
// kesimpulan: Null safety di Dart mewajibkan kita menangani kemungkinan nilai null. Operator ?? memberi solusi singkat: jika variabel di sebelah kirinya null,
// otomatis dipakai nilai cadangan di sebelah kanan, sehingga output tidak pernah menampilkan "null" dan buku tamu tetap rapi.