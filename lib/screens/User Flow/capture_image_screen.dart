import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';

import 'memories_screen.dart';

class MyCapturedImagesScreen extends StatefulWidget {
  const MyCapturedImagesScreen({super.key});

  @override
  State<MyCapturedImagesScreen> createState() => _MyCapturedImagesScreenState();
}

class _MyCapturedImagesScreenState extends State<MyCapturedImagesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: whiteColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: whiteColor,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 17.w),
            child: Icon(
              Icons.flash_on_outlined,
              color: whiteColor,
              size: 19.h,
            ),
          )
        ],
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Image.file(
          storedImage,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
