// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/video_transjakarta.dart';
import '../widgets/kartu_koridor.dart';

class TabVideoPage extends StatefulWidget {
  const TabVideoPage({super.key});

  @override
  State<TabVideoPage> createState() {
    return _TabVideoPageState();
  }
}

class _TabVideoPageState extends State<TabVideoPage> {
  VideoPlayerController? videoController;
  bool isReady = false;
  bool isMemuat = false;
  String? pesanError;
  int selectedIndex = 0;
  int tokenPemuatan = 0;

  VideoTransjakarta get videoAktif => daftarVideoTransjakarta[selectedIndex];

  @override
  void initState() {
    super.initState();
    loadVideo(daftarVideoTransjakarta[selectedIndex]);
  }

  void _tickVideo() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> loadVideo(VideoTransjakarta video) async {
    final token = ++tokenPemuatan;
    final lama = videoController;
    if (lama != null) {
      lama.removeListener(_tickVideo);
      await lama.dispose();
    }
    videoController = null;

    if (mounted) {
      setState(() {
        isReady = false;
        isMemuat = true;
        pesanError = null;
      });
    }

    final controller = video.isStreaming
        ? VideoPlayerController.networkUrl(Uri.parse(video.sumber))
        : VideoPlayerController.asset(video.sumber);

    try {
      await controller.initialize();
      if (!mounted || token != tokenPemuatan) {
        await controller.dispose();
        return;
      }
      controller.addListener(_tickVideo);
      setState(() {
        videoController = controller;
        isReady = true;
        isMemuat = false;
      });
    } catch (error) {
      await controller.dispose();
      if (!mounted || token != tokenPemuatan) {
        return;
      }
      setState(() {
        isReady = false;
        isMemuat = false;
        pesanError =
            'Video gagal dimuat. Periksa koneksi internet lalu pilih ulang video.';
      });
    }
  }

  void selectVideo(int index) {
    if (index == selectedIndex && isReady) {
      return;
    }
    setState(() {
      selectedIndex = index;
      isReady = false;
      pesanError = null;
    });
    loadVideo(daftarVideoTransjakarta[index]);
  }

  @override
  void dispose() {
    videoController?.removeListener(_tickVideo);
    videoController?.dispose();
    super.dispose();
  }

  Widget buildVideoPlayer() {
    if (pesanError != null) {
      return Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam_off, color: Colors.white70, size: 34),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                pesanError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ],
        ),
      );
    }

    if (!isReady || videoController == null) {
      return Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    final controller = videoController!;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 240),
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: AspectRatio(
              aspectRatio: controller.value.aspectRatio,
              child: VideoPlayer(controller),
            ),
          ),
          if (controller.value.isBuffering)
            Container(
              color: const Color(0x88000000),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Buffering...',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildBufferingIndicator() {
    final buffering = videoController?.value.isBuffering ?? false;
    if (!buffering && !isMemuat) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const SizedBox(
            width: 13,
            height: 13,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 8),
          Text(
            videoAktif.isStreaming
                ? 'Menghubungkan ke server streaming...'
                : 'Menyiapkan decoder video lokal...',
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget buildVideoProgress() {
    if (!isReady || videoController == null) {
      return const SizedBox.shrink();
    }
    final controller = videoController!;
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: VideoProgressIndicator(
            controller,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: Color(0xFF0D47A1),
              bufferedColor: Color(0xFF9CB7DC),
              backgroundColor: Color(0xFFDDE5F2),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatWaktu(controller.value.position),
              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
            Text(
              _formatWaktu(controller.value.duration),
              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ],
    );
  }

  String _formatWaktu(Duration d) {
    final menit = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final detik = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$menit:$detik';
  }

  void togglePlayPause() {
    if (!isReady || videoController == null) {
      return;
    }
    final controller = videoController!;
    setState(() {
      if (controller.value.isPlaying) {
        controller.pause();
      } else {
        controller.play();
      }
    });
  }

  Future<void> seekSeconds(int offsetSeconds) async {
    if (!isReady || videoController == null) {
      return;
    }
    final controller = videoController!;
    final target = controller.value.position + Duration(seconds: offsetSeconds);
    final batasAwal = Duration.zero;
    final batasAkhir = controller.value.duration;
    final posisiBaru = target < batasAwal
        ? batasAwal
        : (target > batasAkhir ? batasAkhir : target);
    await controller.seekTo(posisiBaru);
  }

  @override
  Widget build(BuildContext context) {
    final isVideoPlaying =
        isReady && (videoController?.value.isPlaying ?? false);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const KartuKoridor(
              judul: 'Panduan Visual Penumpang',
              subjudul:
                  'Tonton tata cara tap kartu dan kondisi jalur koridor. Pilih video di bawah untuk mengganti sumber pemutaran.',
              ikon: Icons.ondemand_video,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildVideoPlayer(),
                    buildBufferingIndicator(),
                    const SizedBox(height: 10),
                    buildVideoProgress(),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            videoAktif.judul,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _LabelSumber(isStreaming: videoAktif.isStreaming),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      videoAktif.keterangan,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => seekSeconds(-5),
                          icon: const Icon(Icons.replay_5, size: 18),
                          label: const Text('-5s'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                          ),
                        ),
                        const SizedBox(width: 10),
                        FilledButton.icon(
                          onPressed: togglePlayPause,
                          icon: Icon(
                            isVideoPlaying ? Icons.pause : Icons.play_arrow,
                            size: 20,
                          ),
                          label: Text(isVideoPlaying ? 'Pause' : 'Play'),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF0D47A1),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton.icon(
                          onPressed: () => seekSeconds(5),
                          icon: const Icon(Icons.forward_5, size: 18),
                          label: const Text('+5s'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text(
                  'Daftar Video',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  '${daftarVideoTransjakarta.length} video',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: daftarVideoTransjakarta.length,
              itemBuilder: (context, index) {
                final item = daftarVideoTransjakarta[index];
                final aktif = index == selectedIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    color: aktif ? const Color(0xFFEAF1FC) : Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 58,
                        height: 44,
                        decoration: BoxDecoration(
                          color: aktif
                              ? const Color(0xFF0D47A1)
                              : const Color(0xFFEDF2FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          item.isStreaming ? Icons.wifi : Icons.movie,
                          color: aktif
                              ? Colors.white
                              : const Color(0xFF0D47A1),
                          size: 22,
                        ),
                      ),
                      title: Text(
                        item.judul,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: aktif ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        item.isStreaming
                            ? 'Streaming internet'
                            : 'Video lokal di perangkat',
                        style: const TextStyle(fontSize: 11),
                      ),
                      trailing: aktif
                          ? const Icon(
                              Icons.equalizer,
                              color: Color(0xFFD32F2F),
                            )
                          : const Icon(
                              Icons.chevron_right,
                              color: Color(0xFF8A97AB),
                            ),
                      onTap: () => selectVideo(index),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LabelSumber extends StatelessWidget {
  final bool isStreaming;

  const _LabelSumber({required this.isStreaming});

  @override
  Widget build(BuildContext context) {
    final warna = isStreaming
        ? const Color(0xFFB45309)
        : const Color(0xFF1B7F4B);
    final latar = isStreaming
        ? const Color(0xFFFFF1D6)
        : const Color(0xFFE4F5EC);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isStreaming ? 'STREAMING' : 'LOKAL',
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.6,
          color: warna,
        ),
      ),
    );
  }
}
