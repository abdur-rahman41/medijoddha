import 'package:flutter/material.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:video_player/video_player.dart';

class MedijoddhaVideoPlayer extends StatefulWidget {
  final String videoUrl;
  const MedijoddhaVideoPlayer({super.key, required this.videoUrl});

  @override
  State<MedijoddhaVideoPlayer> createState() => _MedijoddhaVideoPlayerState();
}

class _MedijoddhaVideoPlayerState extends State<MedijoddhaVideoPlayer> {

  FlickManager? flickManager;
  // late AppGuidelineViewModel appGuidelineViewModel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    flickManager ??= FlickManager(
      videoPlayerController: VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl)),
    );
  }

  @override
  void dispose() {
    flickManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (flickManager == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return PopScope(
      canPop: !(flickManager!.flickControlManager?.isFullscreen ?? false),
      onPopInvokedWithResult: (didPop, result) {
        if (flickManager!.flickControlManager?.isFullscreen ?? false) {
          flickManager!.flickControlManager!.exitFullscreen();
        }
      },
      child: Scaffold(
        body: FlickVideoPlayer(
          flickManager: flickManager!,
        ),
      ),
    );
  }
}
