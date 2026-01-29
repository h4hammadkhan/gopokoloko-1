import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:image_picker/image_picker.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final picker = ImagePicker();
  File? img;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          // foregroundColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          // shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
          ),
        ),
        // extendBodyBehindAppBar: true,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 68.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    167.h.verticalSpace,
                    RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Edit\nProfile',
                            style: GoogleFonts.poppins(
                                fontSize: 35.sp,
                                color: const Color(0xffA30100),
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    16.h.verticalSpace,
                    const Text(
                      'Edit your profile',
                      style: TextStyle(fontSize: 16, color: Color(0xff03071D)),
                    ),
                    16.h.verticalSpace,
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          _anyFile();
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            img != null
                                ? Container(
                                    width: 102.w,
                                    height: 102.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                      image: DecorationImage(
                                        image: FileImage(img!),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Container(
                                    width: 102.w,
                                    height: 102.h,
                                    decoration: BoxDecoration(
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            'assets/images/memories.png'),
                                        fit: BoxFit.cover,
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(16.r),
                                    ),
                                  ),
                            Positioned(
                              bottom: 0,
                              right: 5.w,
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: const Icon(
                                  Icons.add_circle_outlined,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    48.h.verticalSpace,
                    const Text(
                      'Name',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff667080)),
                    ),
                    4.h.verticalSpace,
                    const NormalTextField(
                      text: 'Enter your name',
                    ),
                    24.h.verticalSpace,
                    const Text(
                      'Phone Number',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff667080)),
                    ),
                    4.h.verticalSpace,
                    const NormalTextField(
                      text: '123 123 123 123',
                    ),
                    24.h.verticalSpace,
                    const Text(
                      'Email',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff667080)),
                    ),
                    4.h.verticalSpace,
                    const NormalTextField(
                      text: 'email@domain.com',
                    ),
                    24.h.verticalSpace,
                    const Text(
                      'Address',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff667080)),
                    ),
                    4.h.verticalSpace,
                    const NormalTextField(
                      text: 'Address',
                    ),
                    24.h.verticalSpace,
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 50.h,
                        width: 295.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: const Color(0xffA30100),
                        ),
                        child: const Center(
                          child: Text(
                            'Save',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              100.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  void _anyFile() async {
    final result = await picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      setState(() {
        img = File(result.path);
      });
    }
  }
}
