void main(){
  Set<String> penghurusHimpunan = {"Andi", "Budi", "Citra", "Dina"};
  Set<String> pesertaLomba = {"Citra", "Eko", "Andi", "Fajar"};

  Set<String> beasiswa = penghurusHimpunan.intersection(pesertaLomba);
  Set<String> seluruhMahasiswaAktif = penghurusHimpunan.union(pesertaLomba);

  print("Mahasiswa yang diajukan beasiswa: $beasiswa");
  print("Total mahasiswa: ${seluruhMahasiswaAktif.length}");
}
// kesimpulan: Operasi himpunan pada Set sangat berguna untuk membandingkan dua kelompok data. intersection() mencari nama yang ada di kedua kelompok (calon penerima beasiswa),
// sedangkan union() menggabungkan semuanya tanpa duplikat sehingga total mahasiswa aktif bisa dihitung dengan tepat.