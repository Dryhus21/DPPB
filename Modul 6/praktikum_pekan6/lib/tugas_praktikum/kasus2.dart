import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus2PassengerCounter(),
  ));
}

// TODO 1: Buat class turunan dari StatefulWidget
class Kasus2PassengerCounter extends StatefulWidget {
  const Kasus2PassengerCounter({super.key});

  // TODO 2: Override method createState
  @override
  State<Kasus2PassengerCounter> createState() =>
      _Kasus2PassengerCounterState();
}

// TODO 3: Buat class State yang terkait dengan Kasus2PassengerCounter
class _Kasus2PassengerCounterState extends State<Kasus2PassengerCounter> {
  int _jumlahPenumpang = 0;
  final int _kapasitasMaksimal = 15;

  void _tambahPenumpang() {
    // TODO 4: Gunakan setState untuk menambah _jumlahPenumpang jika belum mencapai kapasitas
    setState(() {
      if (_jumlahPenumpang < _kapasitasMaksimal) {
        _jumlahPenumpang++;
      }
    });
  }

  void _kurangPenumpang() {
    // TODO 5: Gunakan setState untuk mengurangi _jumlahPenumpang (minimal 0)
    setState(() {
      if (_jumlahPenumpang > 0) {
        _jumlahPenumpang--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isPenuh = _jumlahPenumpang >= _kapasitasMaksimal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 2: Counter Okupansi Halte'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Jumlah Penumpang di Halte',
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 8.0),
            Text(
              '$_jumlahPenumpang',
              style: TextStyle(
                fontSize: 72.0,
                fontWeight: FontWeight.bold,
                color: isPenuh ? Colors.red : Colors.indigo,
              ),
            ),
            Text('dari kapasitas $_kapasitasMaksimal orang'),
            const SizedBox(height: 16.0),
            SizedBox(
              width: 240.0,
              child: LinearProgressIndicator(
                value: _jumlahPenumpang / _kapasitasMaksimal,
                minHeight: 10.0,
                backgroundColor: Colors.indigo.shade100,
                color: isPenuh ? Colors.red : Colors.indigo,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              isPenuh
                  ? 'Halte penuh, penumpang tidak dapat masuk'
                  : 'Halte masih dapat menerima penumpang',
              style: TextStyle(
                color: isPenuh ? Colors.red : Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: isPenuh ? null : _tambahPenumpang,
                  icon: const Icon(Icons.login),
                  label: const Text('Masuk'),
                ),
                const SizedBox(width: 16.0),
                OutlinedButton.icon(
                  onPressed: _kurangPenumpang,
                  icon: const Icon(Icons.logout),
                  label: const Text('Keluar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
