// ignore_for_file: library_private_types_in_public_api
import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

/// Stateful widget to fetch and then display video content.
class MemoriesVideoScreen extends StatefulWidget {
  const MemoriesVideoScreen({super.key});

  @override
  _MemoriesVideoScreenState createState() => _MemoriesVideoScreenState();
}

class _MemoriesVideoScreenState extends State<MemoriesVideoScreen> {
  late VideoPlayerController _controller;
  final picker = ImagePicker();
  Future<void> _captureImage() async {
    await picker.pickImage(source: ImageSource.camera);
  }

  List<CameraDescription>? cameras;
  CameraController? controller;
  XFile? imageNew;
  int selectedIndex = 0;
  int counter = 0;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(
        'https://rr3---sn-4g5lzned.googlevideo.com/videoplayback?expire=1690998982&ei=ZkTKZPPmDcfz1gLGlLHIAw&ip=91.90.122.6&id=o-AFIq0tZH3jP-WpfOoz8NF-WbayBM7XiBXTfiWFK8fFnx&itag=22&source=youtube&requiressl=yes&mh=ML&mm=31%2C29&mn=sn-4g5lzned%2Csn-4g5ednde&ms=au%2Crdu&mv=m&mvi=3&pl=24&initcwndbps=520000&spc=UWF9f4I2AZtM0oshrEwSQnNALtx0hzb_w6nbtdE4ZQ&vprv=1&svpuc=1&mime=video%2Fmp4&ns=d1FdMraFC9hvV_0xL6HH9q4P&cnr=14&ratebypass=yes&dur=15.069&lmt=1681829160143225&mt=1690977181&fvip=2&fexp=24007246%2C24363393&c=WEB&txp=4432434&n=eUFZ_W8VIYW6lw&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cspc%2Cvprv%2Csvpuc%2Cmime%2Cns%2Ccnr%2Cratebypass%2Cdur%2Clmt&sig=AOq0QJ8wRAIgZ7yu9Ar6b1gpKCqxYV4KKDLZKq7FBCe1Yh56cR85t_sCIH5L1U1lG6B6Lncys-EAYGLfo0JyoHeTZox4tNTVpB6-&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AG3C_xAwRgIhAJCE-qHlVMytCluRQXGPXsUSDb5sREUxP19riqZHY4xnAiEAnTrOqbzbLD2GYqZSn2g_9KmVOU1iM9MG6LgSECTNVWY%3D&title=Name%20this%20Car%20%F0%9F%91%80%F0%9F%98%8D%20%23shorts'))
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back,
            size: 28.sp,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        title: Text(
          "Memories",
          style: TextStyle(
            fontSize: 21.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Share.share('This is some text to share.');
            },
            child: const Icon(
              Icons.share,
              color: Colors.black,
            ),
          ),
          20.w.horizontalSpace,
          InkWell(
              onTap: () {
                _captureImage();
              },
              child: SvgPicture.asset("assets/images/Group 11606.svg")),
          20.w.horizontalSpace
        ],
      ),
      backgroundColor: Colors.transparent,
      // extendBody: true,
      extendBodyBehindAppBar: true,
      body: _controller.value.isInitialized
          ? Stack(
              fit: StackFit.expand,
              children: [
                FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    height: _controller.value.size.height,
                    width: _controller.value.size.width,
                    child: VideoPlayer(_controller),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    height: _controller.value.size.height,
                    width: _controller.value.size.width,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          if (_controller.value.isPlaying) {
                            // _controller.pause();

                            isVisible = !isVisible;
                          } else {
                            // _controller.play();
                            // isVisible = !isVisible;
                          }
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Container(),
      bottomNavigationBar: Visibility(
        visible: isVisible,
        child: Center(
          child: GestureDetector(
            onTap: () {
              setState(() {
                if (_controller.value.isPlaying) {
                  _controller.pause();
                } else {
                  Timer(const Duration(seconds: 1), () {
                    setState(() {});
                    isVisible = !isVisible;
                  });
                  _controller.play();
                }
              });
            },
            child: Icon(
              _controller.value.isPlaying
                  ? Icons.pause_circle_outline
                  : Icons.play_circle_fill,
              color: Colors.white,
              size: 80.sp,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
