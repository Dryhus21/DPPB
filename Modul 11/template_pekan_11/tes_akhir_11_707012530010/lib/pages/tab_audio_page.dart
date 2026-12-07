// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../models/halte_transjakarta.dart';
import '../widgets/kartu_koridor.dart';

class TabAudioPage extends StatefulWidget {
  const TabAudioPage({super.key});

  @override
  State<TabAudioPage> createState() {
    return _TabAudioPageState();
  }
}

class _TabAudioPageState extends State<TabAudioPage> {
  late final AudioPlayer audioPlayer;
  late final StreamSubscription<Duration> langgananDurasi;
  late final StreamSubscription<Duration> langgananPosisi;
  late final StreamSubscription<void> langgananSelesai;
  late final StreamSubscription<PlayerState> langgananStatus;

  bool isPlaying = false;
  bool isMuted = false;
  Duration totalDuration = Duration.zero;
  Duration currentPosition = Duration.zero;
  int selectedIndex = 0;
  PlayerState statusPemutar = PlayerState.stopped;

  HalteTransjakarta get halteAktif => daftarHalte[selectedIndex];

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    audioPlayer.setReleaseMode(ReleaseMode.stop);
    audioPlayer.setVolume(1.0);

    langgananDurasi = audioPlayer.onDurationChanged.listen((durasi) {
      safeSetState(() {
        totalDuration = durasi;
      });
    });
    langgananPosisi = audioPlayer.onPositionChanged.listen((posisi) {
      safeSetState(() {
        currentPosition = posisi;
      });
    });
    langgananSelesai = audioPlayer.onPlayerComplete.listen((event) {
      safeSetState(() {
        isPlaying = false;
        currentPosition = Duration.zero;
        statusPemutar = PlayerState.completed;
      });
    });
    langgananStatus = audioPlayer.onPlayerStateChanged.listen((status) {
      safeSetState(() {
        statusPemutar = status;
        isPlaying = status == PlayerState.playing;
      });
    });
  }

  void safeSetState(VoidCallback aksi) {
    if (mounted) {
      setState(aksi);
    }
  }

  @override
  void dispose() {
    langgananDurasi.cancel();
    langgananPosisi.cancel();
    langgananSelesai.cancel();
    langgananStatus.cancel();
    audioPlayer.dispose();
    super.dispose();
  }

  Future<void> putarHalte(int index) async {
    if (index == selectedIndex) {
      if (isPlaying) {
        await pauseHalte();
      } else {
        await lanjutkanHalte();
      }
      return;
    }

    setState(() {
      selectedIndex = index;
      currentPosition = Duration.zero;
      totalDuration = Duration.zero;
      statusPemutar = PlayerState.stopped;
    });
    await audioPlayer.stop();
    await audioPlayer.play(AssetSource(daftarHalte[index].pathAudio));
  }

  Future<void> tombolPutar() async {
    if (isPlaying) {
      await pauseHalte();
    } else {
      await lanjutkanHalte();
    }
  }

  Future<void> lanjutkanHalte() async {
    if (statusPemutar == PlayerState.paused) {
      await audioPlayer.resume();
      return;
    }
    await audioPlayer.stop();
    await audioPlayer.play(AssetSource(halteAktif.pathAudio));
  }

  Future<void> pauseHalte() async {
    await audioPlayer.pause();
  }

  Future<void> stopHalte() async {
    await audioPlayer.stop();
    safeSetState(() {
      isPlaying = false;
      currentPosition = Duration.zero;
      statusPemutar = PlayerState.stopped;
    });
  }

  Future<void> seekKeDetik(double nilaiBaru) async {
    final target = Duration(seconds: nilaiBaru.round());
    await audioPlayer.seek(target);
    safeSetState(() {
      currentPosition = target;
    });
  }

  Future<void> toggleMute() async {
    if (isMuted) {
      await audioPlayer.setVolume(1.0);
    } else {
      await audioPlayer.setVolume(0.0);
    }
    safeSetState(() {
      isMuted = !isMuted;
    });
  }

  String formatDuration(Duration d) {
    String menit = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    String detik = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$menit:$detik';
  }

  String get labelStatus {
    switch (statusPemutar) {
      case PlayerState.playing:
        return 'Sedang diputar';
      case PlayerState.paused:
        return 'Dijeda';
      case PlayerState.completed:
        return 'Selesai';
      case PlayerState.disposed:
        return 'Siap diputar';
      case PlayerState.stopped:
        return 'Siap diputar';
    }
  }

  Color get warnaStatus {
    switch (statusPemutar) {
      case PlayerState.playing:
        return const Color(0xFF1B7F4B);
      case PlayerState.paused:
        return const Color(0xFFB26A00);
      case PlayerState.completed:
        return const Color(0xFF6B21A8);
      case PlayerState.disposed:
      case PlayerState.stopped:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: KartuKoridor(
                judul: 'Pengumuman Kedatangan Bus',
                subjudul:
                    'Pilih halte untuk memutar informasi audio. Empat halte pertama Koridor 1 Blok M menuju Kota.',
                ikon: Icons.campaign,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  const Text(
                    'Daftar Halte',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    '${daftarHalte.length} halte',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                itemCount: daftarHalte.length,
                itemBuilder: (context, index) {
                  final item = daftarHalte[index];
                  final aktif = index == selectedIndex;
                  final sedangDiputar = aktif && isPlaying;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      color: aktif ? const Color(0xFFEAF1FC) : Colors.white,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: aktif
                                ? const Color(0xFF0D47A1)
                                : const Color(0xFFEDF2FA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.location_on,
                            color: aktif ? Colors.white : const Color(0xFF0D47A1),
                          ),
                        ),
                        title: Text(
                          item.nama,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: aktif
                                ? FontWeight.bold
                                : FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          '${item.kode}  •  ${item.keterangan}',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        trailing: sedangDiputar
                            ? const Icon(
                                Icons.graphic_eq,
                                color: Color(0xFFD32F2F),
                              )
                            : const Icon(
                                Icons.play_circle_outline,
                                color: Color(0xFF8A97AB),
                              ),
                        onTap: () => putarHalte(index),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0D47A1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.volume_up,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  halteAktif.nama,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    Container(
                                      width: 7,
                                      height: 7,
                                      decoration: BoxDecoration(
                                        color: warnaStatus,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      labelStatus,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: warnaStatus,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (isMuted) ...[
                                      const SizedBox(width: 8),
                                      const Text(
                                        '• Mute',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: Color(0xFFD32F2F),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: toggleMute,
                            tooltip: isMuted ? 'Nyalakan suara' : 'Matikan suara',
                            icon: Icon(
                              isMuted ? Icons.volume_off : Icons.volume_up,
                              color: isMuted
                                  ? const Color(0xFFD32F2F)
                                  : const Color(0xFF0D47A1),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Slider(
                        min: 0,
                        max: totalDuration.inSeconds > 0
                            ? totalDuration.inSeconds.toDouble()
                            : 1,
                        value: currentPosition.inSeconds
                            .clamp(0, totalDuration.inSeconds)
                            .toDouble(),
                        onChanged: seekKeDetik,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatDuration(currentPosition),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            Text(
                              formatDuration(totalDuration),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: stopHalte,
                              icon: const Icon(Icons.stop, size: 18),
                              label: const Text('Stop'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFD32F2F),
                                side: const BorderSide(
                                  color: Color(0xFFF1C4C4),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 11,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: FilledButton.icon(
                              onPressed: tombolPutar,
                              icon: Icon(
                                isPlaying ? Icons.pause : Icons.play_arrow,
                                size: 20,
                              ),
                              label: Text(isPlaying ? 'Pause' : 'Play'),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFF0D47A1),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 11,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
