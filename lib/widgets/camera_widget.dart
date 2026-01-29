// ignore_for_file: must_be_immutable

library;

import 'dart:async';
import 'dart:developer';
import 'dart:io';
// export 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:gopokoloko/screens/User%20Flow/create_memories.dart';
import 'package:path_provider/path_provider.dart';

class FlutterCamera extends StatefulWidget {
  final Color? color;
  final Color? iconColor;
  Function(XFile)? onImageCaptured;
  Function(XFile)? onVideoRecorded;
  final Duration? animationDuration;
  FlutterCamera(
      {super.key,
      this.onImageCaptured,
      this.animationDuration = const Duration(seconds: 1),
      this.onVideoRecorded,
      this.iconColor = Colors.white,
      required this.color});
  @override
  State<FlutterCamera> createState() => _FlutterCameraState();
}

class _FlutterCameraState extends State<FlutterCamera> {
  List<CameraDescription>? cameras;

  CameraController? controller;
  RxString imagePath = "".obs;
  RxString videoPath = "".obs;

// Stores the video thumbnail
  Future<void> _generateThumbnail() async {
    XFile thumbnailFile = await VideoThumbnail.thumbnailFile(
      video: videoPath.value,
      thumbnailPath: (await getTemporaryDirectory()).path,
    );

    if (thumbnailFile.path != "") {
      imagePath.value = thumbnailFile.path;
    }
  }

  bool volumeControl(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.audioVolumeUp) {
        captureImage();
      }
      if (event.logicalKey == LogicalKeyboardKey.audioVolumeDown) {
        captureImage();
      }
    }
    return true;
  }

  @override
  void initState() {
    HardwareKeyboard.instance.addHandler(volumeControl);
    super.initState();
    initCamera().then((_) {
      ///initialize camera and choose the back camera as the initial camera in use.
      setCamera(0);
    });
  }

  /// calls [availableCameras()] which returns a list<CameraDescription>.
  Future initCamera() async {
    cameras = await availableCameras();
    setState(() {});
  }

  /// chooses the camera to use, where the front camera has index = 1, and the rear camera has index = 0
  void setCamera(int index) {
    controller = CameraController(cameras![index], ResolutionPreset.max);
    controller!.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    });
  }

  /// removes the camera controller from memory after use.
  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  bool _isTouchOn = false;
  bool _isFrontCamera = false;

  ///Switch
  bool _cameraView = true;

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return Container();
    }
    return Scaffold(
      /// Performs the actual switch with an animation when _cameraView is toggled
      body: AnimatedSwitcher(
        duration: widget.animationDuration!,
        // child: _cameraView == true ? cameraView() : videoView(),
        child: cameraView(),
      ),
    );
  }

  /// Take a picture
  /// The picture is returned as an XFile.

  void captureImage() {
    controller!.takePicture().then((value) {
      // Navigator.pop(context);
      widget.onImageCaptured!(value);
      log(value.toString());
      imagePath.value = value.path;
    });
  }

  /// Start a video recording.
  /// The video is returned as an XFile after recording is stopped.
  void setVideo() {
    controller!.startVideoRecording();
  }

  ///Camera View Layout
  Widget cameraView() {
    return Stack(
      key: const ValueKey(0),
      children: [
        /// Ensures the camera preview covers the screen
        SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: CameraPreview(
            controller!,
          ),
        ),

        ///Side controls
        Positioned(
            top: 40,
            right: 0,
            child: Column(
              children: [
                flashToggleWidget(),
              ],
            )),
        Positioned(
            bottom: 20,
            right: 15,
            child: Column(
              children: [
                cameraSwitcherWidget(),
              ],
            )),
        Positioned(
            top: 40,
            left: 0,
            child: Column(
              children: [
                closeCameraWidget(),
              ],
            )),
        _cameraView == false
            ? Positioned(
                bottom: 100.0,
                left: 0,
                right: 0,
                child: Container(
                  alignment: Alignment.bottomCenter,
                  width: 1.sw,
                  child: Text(
                    formatTime(seconds),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink(),

        ///Bottom Controls
        Positioned(
          bottom: 15,
          child: Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(() {
                    return Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: imagePath.value != ""
                          ? GestureDetector(
                              onTap: () {
                                Get.to(
                                  () => CreateMemories(
                                    imageUrl: imagePath.value,
                                    videoUrl: videoPath.value,
                                  ),
                                );
                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  File(imagePath.value),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    );
                  }),
                  120.horizontalSpace,
                  captureImageButton(),
                  // switchToVideoButton(),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  bool _isRecording = false;
  bool _isPaused = false;
  int seconds = 0;
  Timer? timer;

  void startTimer() {
    seconds = 0;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        seconds++;
      });
    });
  }

  void stopTimer() {
    timer?.cancel();
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60; // Get the minutes
    int remainingSeconds = seconds % 60; // Get the remaining seconds
    String minutesStr = minutes.toString().padLeft(2, '0'); // Format minutes
    String secondsStr =
        remainingSeconds.toString().padLeft(2, '0'); // Format seconds
    return "$minutesStr:$secondsStr";
  }

  ///Video View
  Widget videoView() {
    return Stack(
      key: const ValueKey(1),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: CameraPreview(
            controller!,
          ),
        ),
        Positioned(
          bottom: 60.0,
          left: 0,
          right: 0,
          child: Container(
            alignment: Alignment.bottomCenter,
            width: 1.sw,
            // color: Colors.amber,
            child: Text(
              // "00:00",
              formatTime(seconds),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),

        ///Side controlls
        // Positioned(
        //     top: 0,
        //     child: Container(
        //       padding: const EdgeInsets.only(top: 40),
        //       width: MediaQuery.of(context).size.width,
        //       color: widget.color,
        //       height: 100,
        //       child: Row(
        //         children: [
        //           cameraSwitcherWidget(),
        //           Expanded(
        //             child: Container(
        //               alignment: Alignment.center,
        //               child: Text(
        //                 _isRecording == false ? 'Video recording is off' : 'Video recording is on',
        //                 style: TextStyle(color: widget.iconColor, fontSize: 22),
        //               ),
        //             ),
        //           ),
        //           flashToggleWidget()
        //         ],
        //       ),
        //     )),

        ///Bottom Controls
        // Positioned(
        //   bottom: 0,
        //   child: Container(
        //     alignment: Alignment.center,
        //     width: MediaQuery.of(context).size.width,
        //     padding: const EdgeInsets.all(20),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //       children: [
        //         switchToPictureButton(),
        //         const SizedBox(
        //           width: 0.1,
        //         ),
        //         stopAndStartVideoButton(),
        //         const SizedBox(
        //           width: 15,
        //         ),
        //         pauseAndResumeVideoButton(),
        //       ],
        //     ),
        //   ),
        // )
      ],
    );
  }

  /// button to switch from video mode to picture mode
  IconButton switchToPictureButton() {
    return IconButton(
      onPressed: () {
        setState(() {
          ///Show camera view
          _cameraView = true;
        });
      },
      icon: Icon(
        Icons.camera_alt,
        color: widget.iconColor,
        size: 30,
      ),
    );
  }

  /// button to stop and start video
  Widget stopAndStartVideoButton() {
    return IconButton(
      onPressed: () {
        //Start and stop video
        if (_isRecording == false) {
          ///Start
          startTimer();
          controller!.startVideoRecording();
          _isRecording = true;
        } else {
          ///Stop video recording
          controller!.stopVideoRecording().then((value) {
            Get.close(1);
            widget.onVideoRecorded!(value);
          });
          stopTimer();
          _isRecording = false;
        }
        setState(() {});
      },
      icon: Icon(
        Icons.camera,
        color: widget.iconColor,
        size: 50,
      ),
    );
  }

  ///button to pause and resume video
  IconButton pauseAndResumeVideoButton() {
    return IconButton(
      onPressed: () {
        //pause and resume video
        if (_isRecording == true) {
          //pause
          if (_isPaused == true) {
            ///resume
            controller!.resumeVideoRecording();
            _isPaused = false;
          } else {
            ///resume
            controller!.pauseVideoRecording();
            _isPaused = true;
          }
        }
        setState(() {});
      },
      icon: Icon(
        _isPaused == false ? Icons.pause_circle : Icons.play_circle,
        color: widget.iconColor,
        size: 30,
      ),
    );
  }

  /// button to close the camera view
  Widget closeCameraWidget() {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.keyboard_backspace_outlined,
        color: widget.iconColor,
        size: 30,
      ),
    );
  }

  Widget flashToggleWidget() {
    return IconButton(
      onPressed: () {
        if (_isTouchOn == false) {
          controller!.setFlashMode(FlashMode.torch);
          _isTouchOn = true;
        } else {
          controller!.setFlashMode(FlashMode.off);
          _isTouchOn = false;
        }
        setState(() {});
      },
      icon: Icon(_isTouchOn == false ? Icons.flash_on : Icons.flash_off,
          color: widget.iconColor, size: 30),
    );
  }

  /// button to switch between front and rear cameras
  Widget cameraSwitcherWidget() {
    return IconButton(
      onPressed: () {
        if (_isFrontCamera == false) {
          setCamera(1);
          _isFrontCamera = true;
        } else {
          setCamera(0);
          _isFrontCamera = false;
        }
        setState(() {});
      },
      icon:
          Icon(Icons.change_circle_outlined, color: widget.iconColor, size: 40),
    );
  }

  /// Button to switch from picture mode to video mode
  Widget switchToVideoButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _cameraView = false;
        });
      },
      child: const Padding(
        padding: EdgeInsets.only(top: 20.0, left: 10, right: 10),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          radius: 20,
          child: Icon(
            Icons.video_call,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  /// Button to capture image
  Widget captureImageButton() {
    return GestureDetector(
      onLongPressStart: (details) {
        if (_isRecording == false) {
          ///Start
          startTimer();
          controller!.startVideoRecording();
          _isRecording = true;
        }
        _cameraView = false;
        setState(() {});
      },
      onLongPressEnd: (details) {
        if (_isRecording == true) {
          ///Stop video recording
          controller!.stopVideoRecording().then((value) {
            // Navigator.pop(context);
            widget.onVideoRecorded!(value);
            videoPath.value = value.path;
            _generateThumbnail();
          });
          stopTimer();
          _isRecording = false;
        }
        _cameraView = true;

        setState(() {});
      },
      onTap: () {
        captureImage();
      },
      child: Icon(
        Icons.camera,
        color: widget.iconColor,
        size: 50,
      ),
    );
  }
}
