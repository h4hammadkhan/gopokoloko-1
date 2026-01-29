import 'package:gopokoloko/controllers/memories_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/widgets/camera_widget.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  final memoriesController = Get.put(MemoriesController());

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterCamera(
      color: Colors.transparent,
      onImageCaptured: (value) {
        final path = value.path;
        if (path.contains('.jpg')) {}
      },
      onVideoRecorded: (value) {
        final path = value.path;

        if (path.contains('.mp4')) {}
      },
    );
  }
}
