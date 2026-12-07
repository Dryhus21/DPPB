import 'dart:collection';
void main(){
  Queue<String> antrianAlmamater = Queue<String>();

  antrianAlmamater.add("Andi");
  antrianAlmamater.add("Budi");
  antrianAlmamater.add("Citra");

  print("antrian Awal: $antrianAlmamater");

  antrianAlmamater.removeFirst();
  print("andi selesai dilayani. antrian saat ini: $antrianAlmamater");

  antrianAlmamater.addLast("Dina");
  print("Dina masuk mengantre. antrian akhir: $antrianAlmamater");
}

// kesimpulan: Queue menerapkan prinsip FIFO (First In, First Out), sama seperti antrean di dunia nyata. Yang pertama masuk (Andi) dilayani lebih dulu lewat removeFirst(),
// sementara orang baru (Dina) masuk dari belakang lewat addLast(). Struktur ini pas untuk kasus yang mengutamakan urutan kedatangan.