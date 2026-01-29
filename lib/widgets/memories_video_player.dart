import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:video_player/video_player.dart';

class MemoriesVideoPlayer extends StatefulWidget {
  const MemoriesVideoPlayer({super.key, required this.url});

  final String url;

  @override
  State<MemoriesVideoPlayer> createState() => _MemoriesVideoPlayerState();
}

class _MemoriesVideoPlayerState extends State<MemoriesVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(AppUrl.imageUrl + widget.url),
    );

    _initializeVideoPlayerFuture =
        _videoPlayerController.initialize().then((_) {
      setState(() {
        _videoPlayerController.setVolume(0.0);
      });
    });

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      materialProgressColors: ChewieProgressColors(
        handleColor: themeColor,
        playedColor: themeColor,
      ),
      autoPlay: false,
      looping: false,
      showControls: false,
      showOptions: false,
      showControlsOnInitialize: false,
      allowFullScreen: false,
    );
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: const Color.fromARGB(255, 214, 214, 214),
              border: Border.all(
                color: Colors.black,
                width: 1,
              ),
            ),
            child: AspectRatio(
              aspectRatio: _videoPlayerController.value.aspectRatio,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Chewie(controller: _chewieController),
              ),
            ),
          );
        } else {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: const Color.fromARGB(255, 214, 214, 214),
              border: Border.all(
                color: Colors.black,
                width: 1,
              ),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                color: themeColor,
              ),
            ),
          );
        }
      },
    );
  }
}
