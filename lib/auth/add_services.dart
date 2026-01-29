import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/viewlocation.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:image_picker/image_picker.dart';

import '../navbar/controller.dart';

class AddServices extends StatefulWidget {
  const AddServices({super.key});

  @override
  State<AddServices> createState() => _AddServicesState();
}

class _AddServicesState extends State<AddServices> {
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
        title: const Text(
          'Add Service',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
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
        actions: [
          GestureDetector(
            onTap: () {
              Get.to(() => const ViewLocation());
            },
            child: const Text(
              'Skip',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          20.w.horizontalSpace,
        ],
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
                  Text(
                    'Add\nServices ',
                    style: GoogleFonts.poppins(fontSize: 35.sp, color: const Color(0xffA30100), fontWeight: FontWeight.bold),
                  ),
                  16.w.verticalSpace,
                  Text(
                    'Enter Services you want to provide',
                    style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.bold),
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
                  24.w.verticalSpace,
                  const Text(
                    'Phone Number',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,

                  const NormalTextField(text: '123 123 123 123'),
                  24.h.verticalSpace,
                  const Text(
                    'Email',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  const NormalTextField(text: 'email@domain.com'),
                  24.h.verticalSpace,
                  const Text(
                    'Service Name',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  const NormalTextField(text: 'Enter Service name'),
                  24.h.verticalSpace,
                  const Text(
                    'About Service',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  const NormalTextField(
                    text: 'About Service',
                    maxLines: 3,
                  ),
                  // 24.h.verticalSpace,
                  // Text(
                  //   'Gallery',
                  //   style: TextStyle(fontSize: 22, color: Color(0xffA30100), fontWeight: FontWeight.bold),
                  // ),
                  24.w.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      final controller = Get.put(BottomAppBarController());
                      controller.itemSelect(0);
                      // Get.to(() => const BottomAppbar3());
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
                          'Add Service',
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
// // import 'dart:io';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// // import 'package:gopokoloko/utils/colors.dart';
// import 'package:gopokoloko/widgets/auth_textfield.dart';
// import 'package:image_picker/image_picker.dart';

// class AddServices extends StatefulWidget {
//   const AddServices({super.key});

//   @override
//   State<AddServices> createState() => _AddServicesState();
// }

// class _AddServicesState extends State<AddServices> {
//   final picker = ImagePicker();
//   File? createTree;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Scaffold(
//         appBar: AppBar(
//           centerTitle: true,
//           title: Text(
//             'Create Service',
//             style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
//           ),
//           backgroundColor: Colors.transparent,
//           // shadowColor: Colors.transparent,
//           surfaceTintColor: Colors.transparent,
//           leading: GestureDetector(
//             onTap: () {
//               Get.back();
//             },
//             child: const Icon(
//               Icons.arrow_back,
//               color: Color(0xff667080),
//             ),
//           ),
//         ),
//         // extendBodyBehindAppBar: true,
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 68.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     56.h.verticalSpace,
//                     Text(
//                       'Phone Number',
//                       style: TextStyle(fontSize: 14),
//                     ),
//                     4.h.verticalSpace,
//                     AuthTextField(
//                       widthh: 295.w,
//                       isPassword: false,
//                       colors: Color(0xff667080),
//                       hint: '123 123 123 123',
//                     ),
//                     24.h.verticalSpace,
//                     Text(
//                       'Email',
//                       style: TextStyle(fontSize: 14),
//                     ),
//                     4.h.verticalSpace,
//                     AuthTextField(
//                       widthh: 295.w,
//                       isPassword: false,
//                       colors: Color(0xff667080),
//                       hint: 'email@domain.com',
//                     ),
//                     24.h.verticalSpace,
//                     Text(
//                       'Service Name',
//                       style: TextStyle(fontSize: 14),
//                     ),
//                     4.h.verticalSpace,
//                     AuthTextField(
//                       widthh: 295.w,
//                       isPassword: false,
//                       colors: Color(0xff667080),
//                     ),
//                     24.h.verticalSpace,
//                     Text(
//                       'About Service',
//                       style: TextStyle(fontSize: 14),
//                     ),
//                     4.h.verticalSpace,
//                     AuthTextField(
//                       eborder: BorderRadius.circular(30.r),
//                       fborder: BorderRadius.circular(30.r),
//                       maxlines: 4,
//                       widthh: 295.w,
//                       isPassword: false,
//                       hint:
//                           'Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod',
//                       colors: Color(0xff667080),
//                     ),
//                     24.h.verticalSpace,
//                     Text(
//                       'Gallery',
//                       style: TextStyle(
//                           fontSize: 22,
//                           color: Color(0xffA30100),
//                           fontWeight: FontWeight.bold),
//                     ),
//                     24.h.verticalSpace,
//                     GestureDetector(
//                       onTap: () {
//                         _anyFile();
//                       },
//                       child: Container(
//                         height: 66.h,
//                         width: 96.w,
//                         child: Image.asset("assets/images/addcontainer.png"),
//                       ),
//                     ),
//                     24.h.verticalSpace,
//                     Container(
//                       height: 50.h,
//                       width: 295.w,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(22),
//                         color: const Color(0xffA30100),
//                       ),
//                       child: const Center(
//                         child: Text(
//                           'Save',
//                           style: TextStyle(color: Colors.white, fontSize: 14),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _anyFile() async {
//     final result = await picker.pickImage(source: ImageSource.gallery);
//     if (result != null) {
//       setState(() {
//         createTree = File(result.path);
//       });
//     }
//   }
// }
