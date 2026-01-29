// // ignore_for_file: use_full_hex_values_for_flutter_colors

// import 'package:flutter/cupertino.dart';
// import 'package:gopokoloko/controllers/setting_controller/setting_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:gopokoloko/screens/about_app.dart';
// import 'package:gopokoloko/screens/help_support.dart';
// import 'package:gopokoloko/screens/privacy_policy.dart';
// import 'package:gopokoloko/screens/terms_conditionse.dart';
// import 'package:gopokoloko/screens/vendor_flow/block_custom_dialog.dart';

// class UserSetting extends StatefulWidget {
//   const UserSetting({super.key});

//   @override
//   State<UserSetting> createState() => _UserSettingState();
// }

// class _UserSettingState extends State<UserSetting> {
//   final da = Get.put(SettingController());
//   final List<SettingOption> _settingOptions = [
//     SettingOption(name: "Notifications", icon: Container(), onTap: () {}),
//     SettingOption(
//         name: "Help Support",
//         icon: const Icon(Icons.chevron_right_outlined),
//         onTap: () {
//           Get.to(() => const HelpSupport());
//         }),
//     SettingOption(
//         name: "About App",
//         icon: const Icon(Icons.chevron_right_outlined),
//         onTap: () {
//           Get.to(() => const AboutApp());
//         }),
//     SettingOption(
//         name: "Privacy Policy",
//         icon: const Icon(Icons.chevron_right_outlined),
//         onTap: () {
//           Get.to(() => const PrivacyPolicy());
//         }),
//     SettingOption(
//         name: "Terms & Conditions",
//         icon: const Icon(Icons.chevron_right_outlined),
//         onTap: () {
//           Get.to(() => const TermsConditionse());
//         }),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(
//           'Settings',
//           style: TextStyle(
//               fontSize: 21, fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//         backgroundColor: Colors.transparent,
//         surfaceTintColor: Colors.transparent,
//         leading: GestureDetector(
//           onTap: () {
//             Get.back();
//           },
//           child: const Icon(
//             Icons.arrow_back,
//             color: Colors.black,
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // ),
//                 16.h.verticalSpace,
//                 ...List.generate(
//                   _settingOptions.length,
//                   (index) => Column(
//                     children: [
//                       customCard(
//                           title: _settingOptions[index].name,
//                           icon: _settingOptions[index].icon,
//                           onTap: _settingOptions[index].onTap),
//                       16.h.verticalSpace,
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: GestureDetector(
//         onTap: () {
//           showDialog(
//               context: context,
//               builder: (BuildContext context) {
//                 return Obx(() => BlockCustomDialog(
//                       title: "Are you sure you want to\ndelete your account?",
//                       no: "No",
//                       yes: "Yes",
//                       isloading: da.deleteloading.value,
//                       noOnTap: () {
//                         Get.back();
//                       },
//                       yesonTap: () {
//                         da.deleteAcountApi(context: context);
//                       },
//                     ));
//               });
//         },
//         child: SizedBox(
//           height: 100,
//           width: 1.sw,
//           child: Column(
//             children: [
//               Container(
//                 height: 50.h,
//                 width: 295.w,
//                 decoration: BoxDecoration(
//                   color: const Color(0xffA30100),
//                   borderRadius: BorderRadius.circular(100.r),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "Delete Account",
//                     style: GoogleFonts.poppins(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget customCard(
//     {required String title,
//     required Widget icon,
//     required VoidCallback onTap}) {
//   bool isBool = false;
//   return StatefulBuilder(
//     builder: (context, setState) => GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 50.h,
//         width: 382.w,
//         decoration: BoxDecoration(
//           color: const Color(0xffFFFFFF),
//           borderRadius: BorderRadius.circular(50),
//           boxShadow: [
//             BoxShadow(
//               blurRadius: 50.r,
//               color: const Color(0xff19246a40),
//             ),
//           ],
//         ),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w600),
//               ),
//               if (title == "Notifications")
//                 FittedBox(
//                   child: CupertinoSwitch(
//                     trackColor: Colors.black,
//                     value: isBool,
//                     onChanged: (v) {
//                       setState(
//                         () {
//                           isBool = v;
//                         },
//                       );
//                     },
//                   ),
//                 )
//               else
//                 icon,
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

// class SettingOption {
//   final String name;
//   final Widget icon;
//   final VoidCallback onTap;

//   SettingOption({
//     required this.name,
//     required this.icon,
//     required this.onTap,
//   });
// }
