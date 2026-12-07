import 'package:flutter/material.dart';
import 'pages/tab_audio_page.dart';
import 'pages/tab_video_page.dart';

void main() {
  runApp(BelSekolahApp());
}

class BelSekolahApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bel Sekolah Digital',
      theme: ThemeData(
        colorSchemeSeed: Color(0xFF0F766E),
        scaffoldBackgroundColor: Color(0xFFF8FAFC),
        useMaterial3: true,
      ),
      home: BerandaBelPage(),
    );
  }
}

class BerandaBelPage extends StatefulWidget {
  @override
  State<BerandaBelPage> createState() {
    return _BerandaBelPageState();
  }
}

class _BerandaBelPageState extends State<BerandaBelPage> {
  int indeksTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bel Sekolah Digital'),
        backgroundColor: Color(0xFF0F766E),
        foregroundColor: Colors.white,
      ),
      body: indeksTab == 0 ? TabAudioPage() : TabVideoPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indeksTab,
        onTap: (indeksBaru) {
          setState(() {
            indeksTab = indeksBaru;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_active),
            label: 'Bel Audio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Video Sekolah',
          ),
        ],
      ),
    );
  }
}

/*
KESIMPULAN PRAKTIKUM PEKAN 11 - INTEGRASI MULTIMEDIA (AUDIO & VIDEO)

1. Flutter tidak mendekode media sendiri. Perintah play(), pause(), dan seek()
   dikirim lewat Platform Channel ke engine native (ExoPlayer di Android,
   AVPlayer di iOS, HTML5 Media Element di web), lalu event durasi, posisi,
   dan error dikirim balik ke Dart. Karena itu perilaku pemutar bisa berbeda
   antara emulator Android dan preview browser meski kode Dart-nya sama.

2. Pemilihan sumber media menentukan konsekuensi aplikasi. Local asset di
   folder assets/ berjalan offline dan langsung diputar tetapi memperbesar
   ukuran APK, sedangkan network URL membuat aplikasi tetap ringan namun
   bergantung pada kestabilan internet. Keduanya harus didaftarkan dulu di
   pubspec.yaml agar bisa diakses.

3. audioplayers cukup untuk kebutuhan suara tanpa rendering frame video.
   State pemutaran dikelola lewat PlayerState (stopped, playing, paused,
   completed, disposed), sementara onDurationChanged, onPositionChanged, dan
   onPlayerComplete dipakai untuk menyinkronkan durasi, posisi, dan status
   tombol di UI. pause() menyimpan posisi terakhir, sedangkan stop()
   mengembalikan playback ke 00:00. setVolume(0.0) dipakai untuk mute dan
   seek() untuk melompat ke detik tertentu lewat Slider.

4. video_player memakai hardware-accelerated texture rendering sehingga frame
   didekode langsung ke GPU. Controller wajib di-initialize() sebelum
   dipakai, dan seluruh status (isInitialized, isPlaying, isBuffering,
   aspectRatio, duration, position) dibaca dari controller.value.
   VideoPlayer harus dibungkus AspectRatio agar tidak gepeng, dan
   VideoProgressIndicator memberi indikator progres sekaligus scrubbing.

5. Siklus hidup controller wajib dikelola. Setiap listener memakai pengecekan
   mounted sebelum setState() agar tidak error saat widget sudah dilepas, dan
   audioPlayer.dispose() serta videoController.dispose() harus dipanggil di
   dispose() supaya decoder native dilepas dan tidak terjadi memory leak.
   Saat mengganti video, controller lama juga di-dispose lebih dulu.

6. Autoplay Policy browser memblokir pemutaran otomatis tanpa interaksi
   pengguna, sehingga play() harus dipanggil dari callback tombol (onPressed),
   bukan langsung di initState(). Selain itu codec berpengaruh: kombinasi
   H.264 + AAC paling aman, sedangkan HEVC/H.265 sering menimbulkan layar
   hitam atau PlatformException.

Hasil akhir: aplikasi Bel Sekolah Digital dengan BottomNavigationBar dua menu
(Bel Audio dan Video Sekolah). Menu audio memutar tiga jadwal bel lokal dengan
kontrol Play, Pause, Stop, Slider seek, dan Mute. Menu video memutar video
lokal Indonesia Raya serta video streaming, lengkap dengan indikator
buffering, progres video, dan tombol maju/mundur 5 detik.
*/
