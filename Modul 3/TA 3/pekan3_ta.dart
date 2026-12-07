class SensorUdara {
  String lokasi;
  int indeksAQI;
  String statusKualitas = "Belum Dianalisis";

  SensorUdara({required this.lokasi, required this.indeksAQI});

  void analisisUdara() {
    if (indeksAQI <= 50) {
      statusKualitas = "Udara Bersih";
    } else {
      statusKualitas = "Polusi, Wajib Masker!";
    }
  }

  void cetakLaporan() {
    print("Lokasi: $lokasi |  AQI: $indeksAQI | Status: $statusKualitas");
  }
}

void main() {
  List<SensorUdara> sensorUdara = [];

  sensorUdara.add(SensorUdara(lokasi: "Jambi", indeksAQI: 100));
  sensorUdara.add(SensorUdara(lokasi: "Bandung", indeksAQI: 35));
  sensorUdara.add(SensorUdara(lokasi: "IKN", indeksAQI: 63));

  print("=== LAPORAN KUALITAS UDARA DI INDONESIA ===");

  for (SensorUdara s in sensorUdara) {
    s.analisisUdara();
    s.cetakLaporan();
  }
}

// Kesimpulan: Setiap objek SensorUdara menganalisis kualitas udaranya sendiri,
// lalu hasilnya dicetak lewat perulangan pada list.
