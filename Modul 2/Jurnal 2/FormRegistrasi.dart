void main(){
  String inputAngkatan = "Dua Puluh Tiga";
  
  try {
    int angkatanValid = int.parse(inputAngkatan);
    print("Tahun angkatan berhasil disimpan: $angkatanValid");
  } on FormatException catch (e) {
    print("input angkatan harus berupa angka!");
    print("pesan sistem: $e");
  }
  finally {
    print("sistem selesai melakukan pengecekan form pendaftaran.");
  }

}
// kesimpulan: Kasus ini memperlihatkan kombinasi try-on-finally. int.parse() gagal karena input berisi huruf, sehingga FormatException ditangani oleh blok on
// tanpa membuat program berhenti. Blok finally tetap dieksekusi apa pun hasilnya, cocok untuk proses yang harus selalu dijalankan di akhir seperti notifikasi pengecekan selesai.