// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import 'pages/tab_audio_page.dart';
import 'pages/tab_video_page.dart';

void main() {
  runApp(const TransjakartaApp());
}

class TransjakartaApp extends StatelessWidget {
  const TransjakartaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layanan Penumpang Transjakarta',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          primary: const Color(0xFF0D47A1),
          secondary: const Color(0xFFD32F2F),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D47A1),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Color(0xFFE3EAF5)),
          ),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: Color(0xFF0D47A1),
          inactiveTrackColor: Color(0xFFD7E3F5),
          thumbColor: Color(0xFFD32F2F),
          overlayColor: Color(0x1AD32F2F),
          trackHeight: 4,
        ),
      ),
      home: const BerandaTransjakartaPage(),
    );
  }
}

class BerandaTransjakartaPage extends StatefulWidget {
  const BerandaTransjakartaPage({super.key});

  @override
  State<BerandaTransjakartaPage> createState() {
    return _BerandaTransjakartaPageState();
  }
}

class _BerandaTransjakartaPageState extends State<BerandaTransjakartaPage> {
  int indeksTab = 0;
  bool tabVideoPernahDibuka = false;

  void gantiTab(int indeksBaru) {
    setState(() {
      indeksTab = indeksBaru;
      if (indeksBaru == 1) {
        tabVideoPernahDibuka = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.directions_bus_filled,
                color: Color(0xFF0D47A1),
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Transjakarta',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Layanan Penumpang  •  Koridor 1',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: indeksTab,
        children: [
          const TabAudioPage(),
          tabVideoPernahDibuka
              ? const TabVideoPage()
              : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indeksTab,
        onTap: gantiTab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF0D47A1),
        unselectedItemColor: const Color(0xFF8A97AB),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.campaign_outlined),
            activeIcon: Icon(Icons.campaign),
            label: 'Audio Halte',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline),
            activeIcon: Icon(Icons.play_circle),
            label: 'Video',
          ),
        ],
      ),
    );
  }
}
