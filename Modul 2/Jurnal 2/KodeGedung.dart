void main(){
  Map<String, String> KamusGedung = {
    "TULT": "Telkom Landmark Tower",
    "FIT" : "Falkultas Ilmu Terapan",
    "GSG" : "Gedung Serba Guna"
  };
  KamusGedung["GKU"] = "Gedung Kuliah Umum";
  KamusGedung["TULT"] = "Telkom University Landmark Tower (TULT)";
  KamusGedung.remove ("GSG");

  print("Lokasi ujian anda di: ${KamusGedung['TULT']}");
  print("Daftar gedung yang aktif: $KamusGedung");
}
// kesimpulan: Map bekerja seperti kamus: data disimpan dalam pasangan key-value. Lewat contoh ini terlihat cara menambah entri baru (GKU), memperbarui nilai lewat key yang sudah ada (TULT),
// menghapus entri dengan remove(), lalu mengambil satu nilai tertentu hanya dengan menyebut key-nya.