double hitungDiskon(int totalBelanja){
  if(totalBelanja >= 100000){
    return totalBelanja * 0.1;
  } else {
    return 0.0;
  }
}
  void main() {
    int belanjaSaya = 150000;

    double potonganHarga = hitungDiskon(belanjaSaya);

    print("Total Belanja: Rp$belanjaSaya");
    print("Diskon yang didapat: Rp$potonganHarga");
  }

// kesimpulan: Contoh sederhana penerapan fungsi dengan nilai kembalian dan percabangan if-else. Bila total belanja mencapai 100.000 atau lebih, fungsi mengembalikan potongan 10%;
// jika tidak, potongannya nol. Nilai yang dikembalikan itu lalu dipakai di main untuk ditampilkan bersama total belanja.