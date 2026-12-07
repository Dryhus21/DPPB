import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus3SaklarPju(),
  ));
}

// TODO 1: Buat class turunan dari StatefulWidget
class Kasus3SaklarPju extends StatefulWidget {
  const Kasus3SaklarPju({super.key});

  // TODO 2: Override method createState
  @override
  State<Kasus3SaklarPju> createState() => _Kasus3SaklarPjuState();
}

// TODO 3: Buat class State yang terkait dengan Kasus3SaklarPju
class _Kasus3SaklarPjuState extends State<Kasus3SaklarPju> {
  bool _lampuMenyala = false;

  void _toggleLampu(bool nilai) {
    // TODO 4: Gunakan setState untuk mengubah status _lampuMenyala
    setState(() {
      _lampuMenyala = nilai;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color warnaStatus = _lampuMenyala ? Colors.amber : Colors.grey;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 3: Saklar Smart PJU'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(24.0),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Lampu Jalan Jenderal Sudirman',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
                const SizedBox(height: 24.0),
                // TODO 5: Tampilkan ikon lampu dengan warna yang berubah sesuai state
                Icon(
                  _lampuMenyala ? Icons.lightbulb : Icons.lightbulb_outline,
                  size: 96.0,
                  color: warnaStatus,
                ),
                const SizedBox(height: 12.0),
                Text(
                  _lampuMenyala ? 'LAMPU MENYALA' : 'LAMPU MATI',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: warnaStatus,
                  ),
                ),
                const SizedBox(height: 24.0),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Saklar'),
                    const SizedBox(width: 12.0),
                    // TODO 6: Hubungkan Switch dengan method _toggleLampu
                    Switch(
                      value: _lampuMenyala,
                      onChanged: _toggleLampu,
                      activeThumbColor: Colors.amber,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
