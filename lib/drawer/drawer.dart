// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/authControllers/logout_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/navbar/controller.dart';
import 'package:gopokoloko/screens/setting.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:image_picker/image_picker.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  final al = Get.put(LogoutController());
  final servicebottom = Get.put(BottomAppBarController());
  final uc = Get.put(UserDetailController());
  final picker = ImagePicker();
  File? createTree;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 0.021.sh, bottom: 0.042.sh),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
      ),
      child: Drawer(
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.only(left: 48.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Image.asset(
                            "assets/images/cross.png",
                            scale: 4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      servicebottom.itemSelect(2);
                      Get.back();
                      // Get.to(() => const BottomAppbar3());
                    },
                    child: LoaderImage(
                      otherUrl: false,
                      width: 80.w,
                      url: uc.userDetail.value.profileImage!.isEmpty
                          ? 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png'
                          : uc.userDetail.value.profileImage!,
                      height: 80.h,
                      borderRadius: 100,
                    ),
                  ),
                  10.h.verticalSpace,
                  Text(
                    uc.userDetail.value.userName!,
                    style: TextStyle(
                        fontSize: 17.sp,
                        color: const Color(0xffA30100),
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    uc.userDetail.value.email!,
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xff667080),
                        fontWeight: FontWeight.normal),
                  ),
                  0.017.sh.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      final controller = Get.put(BottomAppBarController());
                      controller.itemSelect(0);
                      Get.back();
                    },
                    child: Text(
                      'Home',
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xff667080),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  0.027.sh.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      final controller = Get.put(BottomAppBarController());
                      controller.itemSelect(2);
                      Get.back();
                    },
                    child: Text(
                      'Services',
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xff667080),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  0.027.sh.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const Setting());
                    },
                    child: Text(
                      'Settings',
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xff667080),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  //  print('object');
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                          surfaceTintColor: Colors.white,
                          actions: [
                            Column(
                              children: [
                                40.w.verticalSpace,
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: const TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            'Are You Sure You\nWant to logout?',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                                38.h.verticalSpace,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Container(
                                        height: 50.h,
                                        width: 133.w,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: const Color(0xff19246a33)),
                                          borderRadius:
                                              BorderRadius.circular(30.r),
                                        ),
                                        child: const Center(
                                          child: Text(
                                            'No ',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xff03071D)),
                                          ),
                                        ),
                                      ),
                                    ),
                                    12.h.horizontalSpace,
                                    GestureDetector(
                                      onTap: () async {
                                        al.logoutApi(context: context);
                                      },
                                      child: Container(
                                        height: 50.h,
                                        width: 133.w,
                                        decoration: BoxDecoration(
                                          color: const Color(0xffA30100),
                                          border:
                                              Border.all(color: Colors.white),
                                          borderRadius:
                                              BorderRadius.circular(30.r),
                                        ),
                                        child: const Center(
                                          child: Text(
                                            'Yes ',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ]);
                    },
                  );
                },
                child: Container(
                  height: 0.053.sh,
                  width: 132.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22.r),
                    color: const Color(0xffA30100),
                  ),
                  margin: EdgeInsets.only(bottom: 0.033.sh),
                  child: const Center(
                    child: Text(
                      'Logout',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void anyFile() async {
    final result = await picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      setState(() {
        createTree = File(result.path);
      });
    }
  }
}
