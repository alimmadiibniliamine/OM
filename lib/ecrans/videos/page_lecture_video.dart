import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class PageLectureVideo extends StatefulWidget {
  final String cheminVideo;

  const PageLectureVideo({
    super.key,
    required this.cheminVideo,
  });

  @override
  State<PageLectureVideo> createState() => _PageLectureVideoState();
}

class _PageLectureVideoState extends State<PageLectureVideo> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.cheminVideo)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vidéo")),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
