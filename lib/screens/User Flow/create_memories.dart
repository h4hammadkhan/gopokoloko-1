import 'dart:io';
import 'package:gopokoloko/controllers/memories_controller.dart';
import 'package:gopokoloko/drawer/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class CreateMemories extends StatefulWidget {
  const CreateMemories(
      {super.key, required this.imageUrl, required this.videoUrl});
  final String imageUrl;
  final String videoUrl;
  @override
  State<CreateMemories> createState() => _CreateMemoriesState();
}

class _CreateMemoriesState extends State<CreateMemories> {
  final mc = Get.put(MemoriesController());

  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;

  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    if (widget.videoUrl.isNotEmpty) {
      _videoPlayerController =
          VideoPlayerController.file(File(widget.videoUrl));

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
        showControls: true,
        showOptions: true,
        showControlsOnInitialize: false,
        allowFullScreen: true,
      );
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerScreen(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: Builder(
          builder: (BuildContext context) {
            return GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Image.asset(
                "assets/images/drawer.png",
                scale: 4,
              ),
            );
          },
        ),
        centerTitle: true,
        title: Text(
          'Memories',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 21),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              _showShareModal();
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/icons/Path 2636.svg",
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              // mc.showMediaSelectionDialog(context, isFrom: false);
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset("assets/images/cameraonmemories.svg"),
            ),
          ),
          10.horizontalSpace,
        ],
      ),
      body: GetBuilder<MemoriesController>(
        builder: (mc) {
          return Center(
            child: widget.videoUrl != ''
                ? FutureBuilder(
                    future: _initializeVideoPlayerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return AspectRatio(
                          aspectRatio: _videoPlayerController.value.aspectRatio,
                          child: Chewie(controller: _chewieController),
                        );
                      } else {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: themeColor,
                          ),
                        );
                      }
                    },
                  )
                : Image.file(File(widget.imageUrl)),
          );
        },
      ),
      // Center(
      //   child: Obx(() {
      //     return AspectRatio(
      //       aspectRatio: _videoPlayerController.value.aspectRatio,
      //       child: Chewie(controller: _chewieController),
      //     );
      //     // Image.file(mc.mediaFile.value!);
      // FutureBuilder(
      //   future: _initializeVideoPlayerFuture,
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.done) {
      //       return AspectRatio(
      //         aspectRatio: _videoPlayerController.value.aspectRatio,
      //         child: Chewie(controller: _chewieController),
      //       );
      //     } else {
      //       return const Center(
      //         child: CircularProgressIndicator(
      //           color: Colors.pink,
      //         ),
      //       );
      //     }
      //   },
      // );
      //     // if (mc.isVideo.value) {
      //     //   return _controller.value.isInitialized
      //     //       ? Stack(
      //     //           alignment: Alignment.center,
      //     //           children: [
      //     //             GestureDetector(
      //     //               onTap: _togglePlayPause, // Toggle play/pause on tap
      //     // child: AspectRatio(
      //     //   aspectRatio: _controller.value.aspectRatio,
      //     //   child: VideoPlayer(_controller),
      //     // ),
      //     //             ),
      //     //             // Show play or pause icon based on the current state
      //     //             if (!isPlaying)
      //     //               Icon(
      //     //                 Icons.play_arrow,
      //     //                 size: 80,
      //     //                 color: Colors.white.withAlpha((0.8 * 255).round()),
      //     //               ),
      //     //           ],
      //     //         )
      //     //       : const CircularProgressIndicator();
      //     // } else if (mc.mediaFile.value != null) {
      //     //   return Image.file(mc.mediaFile.value!);
      //     // } else {
      //     //   return const Text("No media selected");
      //     // }
      //   }),
      // ),

      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(vertical: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: 50.h,
                width: 130.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Center(
                  child: Text(
                    'Delete',
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            12.horizontalSpace,
            Obx(() => GestureDetector(
                  onTap: () {
                    mc.createMemoryApi(
                      context: context,
                      url: widget.videoUrl != ''
                          ? File(widget.videoUrl)
                          : File(widget.imageUrl),
                    );
                  },
                  child: mc.issave.value
                      ? SizedBox(
                          height: 50.h,
                          width: 130.w,
                          child: Utils.spinkitFadingCircle,
                        )
                      : Container(
                          height: 50.h,
                          width: 130.w,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: themeColor,
                              width: 1,
                            ),
                            color: themeColor,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Center(
                            child: Text(
                              'Save',
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                )),
          ],
        ),
      ),
    );
  }

  void _showShareModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              padding: EdgeInsets.all(20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Share',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 22.sp,
                      color: const Color(
                          0xffA30100), // Customize the color as per your need
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildShareOption(
                        image: "assets/images/facebookpng.png",
                        label: 'Facebook',
                        onTap: () {
                          // Handle Facebook share
                        },
                      ),
                      _buildShareOption(
                        image:
                            "assets/images/instagram.png", // Placeholder for Instagram icon
                        label: 'Instagram',
                        onTap: () {
                          // Handle Instagram share
                        },
                      ),
                      _buildShareOption(
                        image: "assets/images/gmail.png",
                        label: 'Gmail',
                        onTap: () {
                          // Handle Gmail share
                        },
                      ),
                      _buildShareOption(
                        image: "assets/images/whatsapp.png",
                        label: 'WhatsApp',
                        onTap: () {
                          // Handle WhatsApp share
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: 20,
              top: 20,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const Icon(
                  Icons.close,
                  size: 30,
                  color: Color(0xff667080),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildShareOption({
    required String image,
    required String label,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 54.h,
            width: 54.w,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha((0.3 * 255).round()),
                  spreadRadius: 2,
                  blurRadius: 2,
                ),
              ],
              borderRadius: BorderRadius.circular(100),
            ),
            child: Image.asset(image),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              color: const Color(0xff03071D),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
