import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:image_picker/image_picker.dart';

import '../utils/colors.dart';

class EditService extends StatefulWidget {
  const EditService({super.key});

  @override
  State<EditService> createState() => _EditServiceState();
}

class _EditServiceState extends State<EditService> {
  final ImagePicker imagePicker = ImagePicker();
  List<File> _selectedImages = [];
  Future<void> _pickImages() async {
    List<XFile>? images = await ImagePicker().pickMultiImage();

    setState(() {
      _selectedImages = images.map((XFile image) => File(image.path)).toList();
    });
  }

  void removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Edit Service',
          style: GoogleFonts.poppins(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        // shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Color(0xff667080),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 68.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  56.h.verticalSpace,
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
                    'Service Name',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  const NormalTextField(
                    text: 'Enter your service name',
                  ),
                  24.h.verticalSpace,
                  const Text(
                    'About Service',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  //
                  TextFormField(
                    maxLines: 3,
                    cursorColor: kFieldHintColor,
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: const Color(0xff747474),
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                      // prefixIcon: Icon(Icons.email),
                      filled: true,
                      fillColor: Colors.white,

                      hintText:
                          "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod",

                      hintStyle: TextStyle(
                          color: const Color(0xff747474),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                      // contentPadding: EdgeInsets.symmetric(
                      //     horizontal: 20.w, vertical: 25.h),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: kFieldHintColor, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: kFieldHintColor, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color:
                                kFieldHintColor.withAlpha((0.3 * 255).round()),
                            width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                    ),
                  ),
                  24.h.verticalSpace,
                  const Text(
                    'Gallery',
                    style: TextStyle(
                        fontSize: 22,
                        color: Color(0xffA30100),
                        fontWeight: FontWeight.bold),
                  ),
                  24.w.verticalSpace,
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 2 / 1.5.sp,
                    children: [
                      ..._selectedImages.map((File image) {
                        return Container(
                          height: 66.h,
                          width: 96.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            image: DecorationImage(
                              image: FileImage(image),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.black,
                          ),
                        );
                      }),
                      GestureDetector(
                        onTap: _pickImages,
                        child: SizedBox(
                          height: 66.h,
                          width: 96.w,
                          child: Image.asset("assets/images/addcontainer.png"),
                        ),
                      ),
                    ],
                  ),
                  // Row(
                  //   children: [
                  //     _pickImage != null
                  //         ? Container(
                  //             height: 66.h,
                  //             width: 96.w,
                  //             decoration: BoxDecoration(
                  //               borderRadius: BorderRadius.circular(8.r),
                  //               image: DecorationImage(
                  //                 image: FileImage(_pickImage!),
                  //                 fit: BoxFit.cover,
                  //               ),
                  //             ),
                  //           )
                  //         : Container(),
                  //     GestureDetector(
                  //       onTap: () {
                  //         _anyFile();
                  //       },
                  //       child: Container(
                  //         height: 66.h,
                  //         width: 96.w,
                  //         child:
                  //             Image.asset("assets/images/addcontainer.png"),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  24.h.verticalSpace,
                  GestureDetector(
                    // onTap: () {
                    //   Get.to(() => const Service1());
                    // },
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
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                  24.h.verticalSpace,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
