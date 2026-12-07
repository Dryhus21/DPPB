void validasiPassword(String password ){
if(password.length < 8){
 throw Exception("Password terlalu pendek! minimal 8 karakter.");
}
print("Password valid dan berhasil disimpan di database.");
}

void main(){
try {
  validasiPassword("budi123");
} catch (e) {
  print("Pendaftaran gagal!");
  print("pesan error; $e");
}
}
// kesimpulan: Di sini konsep exception digunakan untuk menjaga keamanan akun. Fungsi validasiPassword menolak password yang panjangnya di bawah 8 karakter dengan cara melempar Exception.
// Di main, blok try-catch menampung error tersebut sehingga program tidak crash dan pesan kegagalan pendaftaran tetap tampil di layar.