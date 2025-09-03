// import 'package:flutter/material.dart';
// import 'package:flick_video_player/flick_video_player.dart';
// import 'package:get/get.dart';
// import 'package:tcoin/view_model/video/video_tutorial_view_model.dart';
// import 'package:video_player/video_player.dart';

// class TcoinVideoPlayer extends StatefulWidget {
//   const TcoinVideoPlayer({super.key});

//   @override
//   State<TcoinVideoPlayer> createState() => _TcoinVideoPlayerState();
// }

// class _TcoinVideoPlayerState extends State<TcoinVideoPlayer> {

//   late FlickManager flickManager;
//   final videoTutorialViewModel = Get.find<VideoTutorialViewModel>();

//   @override
//   void initState() {
//     super.initState();
//     flickManager = FlickManager(
//       videoPlayerController: VideoPlayerController.networkUrl(Uri.parse(videoTutorialViewModel.videoUrl)),
//     );
//   }

//  @override
//   void dispose() {
//     if(!flickManager.flickControlManager!.isFullscreen){
//       flickManager.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: flickManager.flickControlManager!.isFullscreen ? false : true,
//       onPopInvokedWithResult: (didPop, result) {
//         if(flickManager.flickControlManager!.isFullscreen){
//           flickManager.flickControlManager!.exitFullscreen();
//         }
//       },
//       child: Scaffold(
//         body: FlickVideoPlayer(
//           flickManager: flickManager,
//         ),
//       ),
//     );
//   }
// }