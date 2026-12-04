import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../services/dashcam_service.dart';

class LivePreviewPage extends StatefulWidget {
  const LivePreviewPage({super.key});

  @override
  State<LivePreviewPage> createState() => _LivePreviewPageState();
}

class _LivePreviewPageState extends State<LivePreviewPage> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(DashcamService.streamUrl))
      ..initialize().then((_) => setState(() {}))
      ..play();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("实时画面")),
      backgroundColor: Colors.black,
      body: Center(
        child: _controller?.value.isInitialized == true
            ? AspectRatio(aspectRatio: _controller!.value.aspectRatio, child: VideoPlayer(_controller!))
            : const Text("等待视频流加载 / 当前不支持该流协议", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
