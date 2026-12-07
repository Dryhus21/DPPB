void main(){
List<String> pendaftaranKasar = ["Andi", "Budi", "Citra", "Andi","Budi"];
print("total pendaftar awal : ${pendaftaranKasar.length}");

Set<String> pendaftaranBersih = pendaftaranKasar.toSet();
print("total pendaftar valid : ${pendaftaranBersih.length}");
}
// kesimpulan: Intinya, List dipakai saat data mentah masih boleh ada nama ganda. Setelah dikonversi ke Set lewat toSet(), nama yang duplikat otomatis tersaring
// sehingga jumlah pendaftar yang dihitung hanya menghitung tiap orang satu kali saja.