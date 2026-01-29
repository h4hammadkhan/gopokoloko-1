// ignore_for_file: prefer_typing_uninitialized_variables
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'capture_image_screen.dart';

var storedImage;

// ignore: must_be_immutable
class MemoriesScreen extends StatefulWidget {
  MemoriesScreen({super.key});
  File? storedImage;

  @override
  State<MemoriesScreen> createState() => _MemoriesScreenState();
}

class _MemoriesScreenState extends State<MemoriesScreen> {
  File? _image;
  final picker = ImagePicker();
  Future<void> _captureImage() async {
    final pickedImage = await picker.pickImage(source: ImageSource.camera);
    Get.to(() => const MyCapturedImagesScreen());

    setState(() {
      if (pickedImage != null) {
        _image = File(pickedImage.path);
        storedImage = _image;
      }
    });
  }

  List<CameraDescription>? cameras; //list out the camera available
  CameraController? controller; //controller for camera
  XFile? imageNew; //for caputred image
  int selectedIndex = 0;
  int counter = 0;
  @override
  void initState() {
    loadCamera();
    super.initState();
  }

  loadCamera() async {
    cameras = await availableCameras();
    if (cameras != null) {
      controller = CameraController(cameras![counter], ResolutionPreset.max);
      counter = 1;
      //cameras[0] = first camera, change to 1 to another camera

      controller!.initialize().then((_) {
        if (!mounted) {
          return;
        }
        setState(() {});
      });
    } else {
      debugPrint("NO any camera found");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back_rounded,
            color: mgrey,
          ),
        ),
        centerTitle: true,
        title: Text(
          textAlign: TextAlign.center,
          'Memories',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: bold),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 25.w),
            child: GestureDetector(
              onTap: () {
                _captureImage();
              },
              child: SvgPicture.asset("assets/images/Group 11606.svg"),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: whiteColor,
          height: Get.height,
          width: Get.width,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha((0.3 * 255).round()),
                      // spreadRadius: 5,
                      blurRadius: 8,
                      offset: const Offset(0, -4), // changes position of shadow
                    ),
                  ],
                  color: whiteColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r)),
                ),
                child: Column(
                  children: [
                    GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.55,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15),
                      clipBehavior: Clip.none,
                      itemCount: image.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            selectedIndex = index;
                            setState(() {});
                          },
                          child: Container(
                              clipBehavior: Clip.hardEdge,
                              width: 118.w,
                              margin: selectedIndex == index
                                  ? EdgeInsets.all(5.r)
                                  : null,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey
                                          .withAlpha((0.5 * 255).round()),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      offset: const Offset(2, 4))
                                ],
                                // color: Colors.red,
                                image: DecorationImage(
                                    image: AssetImage(image[index]),
                                    fit: BoxFit.cover),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: selectedIndex == index
                                  ? const Center(
                                      child: Icon(
                                        Icons.play_circle_filled_rounded,
                                        color: whiteColor,
                                        size: 50,
                                      ),
                                    )
                                  : null),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<String> image = [
    "assets/images/Rectangle 1468.png",
    "assets/images/Rectangle 1469.png",
    "assets/images/Rectangle 1470.png",
    "assets/images/Rectangle 1471.png"
  ];
}
