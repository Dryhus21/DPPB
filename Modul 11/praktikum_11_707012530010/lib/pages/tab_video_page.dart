import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/video_sekolah.dart';

class TabVideoPage extends StatefulWidget {
  @override
  State<TabVideoPage> createState() {
    return _TabVideoPageState();
  }
}

class _TabVideoPageState extends State<TabVideoPage> {
  VideoPlayerController? videoController;
  bool isReady = false;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    if (daftarVideoSekolah.isNotEmpty) {
      loadVideo(daftarVideoSekolah[selectedIndex]);
    }
  }

  void loadVideo(VideoSekolah video) {
    isReady = false;
    if (video.isStreaming) {
      // TODO 16: Inisialisasi VideoPlayerController.networkUrl
      videoController = VideoPlayerController.networkUrl(
        Uri.parse(video.sumber),
      );
    } else {
      // TODO 17: Inisialisasi VideoPlayerController.asset
      videoController = VideoPlayerController.asset(video.sumber);
    }
    // TODO 18: Panggil initialize() lalu ubah isReady = true
    videoController?.initialize().then((_) {
      if (mounted) {
        setState(() {
          isReady = true;
        });
      }
    });
  }

  void selectVideo(int index) {
    videoController?.dispose();
    setState(() {
      selectedIndex = index;
      isReady = false;
    });
    loadVideo(daftarVideoSekolah[index]);
  }

  @override
  void dispose() {
    // TODO 19: Bebaskan memori videoController sebelum super.dispose()
    videoController?.dispose();
    super.dispose();
  }

  // TODO 20: Bangun tampilan AspectRatio dan VideoPlayer
  Widget buildVideoPlayer() {
    if (!isReady || videoController == null) {
      return SizedBox(
        height: 180,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: AspectRatio(
        aspectRatio: videoController!.value.aspectRatio,
        child: VideoPlayer(videoController!),
      ),
    );
  }

  // TODO 21: Bangun indikator buffering
  Widget buildBufferingIndicator() {
    if (videoController?.value.isBuffering ?? false) {
      return Padding(
        padding: EdgeInsets.only(top: 8),
        child: Text('Memuat streaming video...'),
      );
    }
    return SizedBox.shrink();
  }

  // TODO 22: Bangun VideoProgressIndicator
  Widget buildVideoProgress() {
    if (!isReady || videoController == null) {
      return SizedBox.shrink();
    }
    return VideoProgressIndicator(videoController!, allowScrubbing: true);
  }

  // TODO 23: Implementasikan togglePlayPause()
  void togglePlayPause() {
    if (!isReady || videoController == null) {
      return;
    }
    setState(() {
      if (videoController!.value.isPlaying) {
        videoController!.pause();
      } else {
        videoController!.play();
      }
    });
  }

  // TODO 24: Implementasikan seekSeconds()
  Future<void> seekSeconds(int offsetSeconds) async {
    if (!isReady || videoController == null) {
      return;
    }
    Duration currentPosition = videoController!.value.position;
    Duration targetPosition =
        currentPosition + Duration(seconds: offsetSeconds);
    if (targetPosition < Duration.zero) {
      targetPosition = Duration.zero;
    }
    if (targetPosition > videoController!.value.duration) {
      targetPosition = videoController!.value.duration;
    }
    await videoController!.seekTo(targetPosition);
  }

  @override
  Widget build(BuildContext context) {
    String activeTitle = daftarVideoSekolah.isNotEmpty
        ? daftarVideoSekolah[selectedIndex].judul
        : 'Belum ada video';
    String activeDesc = daftarVideoSekolah.isNotEmpty
        ? daftarVideoSekolah[selectedIndex].keterangan
        : '';
    bool isVideoPlaying =
        isReady && (videoController?.value.isPlaying ?? false);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildVideoPlayer(),
                      buildBufferingIndicator(),
                      SizedBox(height: 10),
                      buildVideoProgress(),
                      SizedBox(height: 10),
                      Text(
                        activeTitle,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        activeDesc,
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              seekSeconds(-5);
                            },
                            icon: Icon(Icons.replay_5),
                            label: Text('-5s'),
                          ),
                          SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              togglePlayPause();
                            },
                            icon: Icon(
                              isVideoPlaying ? Icons.pause : Icons.play_arrow,
                            ),
                            label: Text(isVideoPlaying ? 'Pause' : 'Play'),
                          ),
                          SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: () {
                              seekSeconds(5);
                            },
                            icon: Icon(Icons.forward_5),
                            label: Text('+5s'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Daftar Video',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: daftarVideoSekolah.length,
                itemBuilder: (context, index) {
                  VideoSekolah item = daftarVideoSekolah[index];
                  bool aktif = index == selectedIndex;
                  return Card(
                    margin: EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Container(
                        width: 64,
                        height: 44,
                        decoration: BoxDecoration(
                          color: aktif
                              ? Color(0xFF0F766E)
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.play_arrow,
                          color: aktif ? Colors.white : Colors.black54,
                        ),
                      ),
                      title: Text(
                        item.judul,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(item.keterangan),
                      selected: aktif,
                      onTap: () {
                        selectVideo(index);
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
