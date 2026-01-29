// import 'package:gopokoloko/staticData/upcoming_events_cart.dart';
// import 'package:gopokoloko/screens/vendor_flow/john_doe_gallery_screen.dart';

// import 'package:flutter/material.dart';
// import '../../staticData/chat_screen_model.dart';

// class ServiceProviderProfile extends StatefulWidget {
//   const ServiceProviderProfile({super.key});

//   @override
//   State<ServiceProviderProfile> createState() => _ServiceProviderProfileState();
// }

// class _ServiceProviderProfileState extends State<ServiceProviderProfile> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteColor,
//       appBar: AppBar(
//         leading: const GetBack(
//           child: Icon(
//             Icons.arrow_back_rounded,
//             color: mgrey,
//           ),
//         ),
//         surfaceTintColor: Colors.transparent,
//         centerTitle: true,
//         title: Text(
//           'Service Provider',
//           style: GoogleFonts.poppins(fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
//         ),
//       ),
//       resizeToAvoidBottomInset: true,
//       body: Stack(
//         children: [
//           SizedBox(
//             height: Get.height,
//             width: Get.width,
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   CircleAvatar(
//                     backgroundColor: Colors.white,
//                     radius: 45.r,
//                     child: Padding(
//                       padding: EdgeInsets.all(3.0.r),
//                       child: Image.asset(chatModel[0].image),
//                     ),
//                   ),
//                   Text(
//                     "Anna Baker",
//                     style: TextStyle(fontSize: 17.sp, fontWeight: semiBold, color: themeColor),
//                   ),
//                   10.h.verticalSpace,
//                   Text(
//                     "abc123@gmail.Com",
//                     style: TextStyle(fontSize: 14.sp, fontWeight: regular, color: grayColor),
//                   ),
//                   10.h.verticalSpace,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.phone,
//                         color: blackColor,
//                         size: 20.r,
//                       ),
//                       7.w.horizontalSpace,
//                       Text(
//                         "123 - 123 - 1233",
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           fontWeight: regular,
//                           color: const Color(0xff03071D),
//                         ),
//                       )
//                     ],
//                   ),
//                   10.h.verticalSpace,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SvgPicture.asset("assets/images/Icon material-location-on.svg"),
//                       7.w.horizontalSpace,
//                       Text(
//                         "Abc, England, 12345",
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           fontWeight: regular,
//                           color: const Color(0xff03071D),
//                         ),
//                       )
//                     ],
//                   ),
//                   10.h.verticalSpace,
//                 ],
//               ),
//             ),
//           ),
//           30.h.verticalSpace,
//           Positioned(
//             bottom: 0,
//             top: 220,
//             child: Container(
//               padding: EdgeInsets.only(top: 30.h),
//               decoration: BoxDecoration(
//                   boxShadow: [BoxShadow(color: Colors.grey.withAlpha((0.5 * 255).round()), blurRadius: 24, spreadRadius: 0, offset: const Offset(0, -4))],
//                   color: whiteColor,
//                   borderRadius: BorderRadius.only(topLeft: Radius.circular(50.r), topRight: Radius.circular(50.r))),
//               width: Get.width,
//               height: MediaQuery.of(context).size.height * 0.65,
//               child: SingleChildScrollView(
//                 child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 30.w),
//                     child: Text(
//                       "Service",
//                       style: TextStyle(fontSize: 22.sp, fontWeight: bold, color: themeColor),
//                     ),
//                   ),
//                   20.h.verticalSpace,
//                   SizedBox(
//                     height: 380.h,
//                     width: Get.width,
//                     child: ListView.builder(
//                       clipBehavior: Clip.none,
//                       itemCount: upComingList.length,
//                       padding: EdgeInsets.only(left: 30.w),
//                       shrinkWrap: true,
//                       scrollDirection: Axis.horizontal,
//                       itemBuilder: (context, index) {
//                         return Container(
//                           margin: index == 0 ? null : EdgeInsets.only(left: 24.w),
//                           width: 288.w,
//                           decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: whiteColor, boxShadow: [
//                             BoxShadow(
//                               color: grayColor.withAlpha((0.4 * 255).round()),

//                               blurRadius: 12,
//                               offset: const Offset(4, 0), // changes position of shadow
//                             )
//                           ]),
//                           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                             Stack(
//                               // clipBehavior: Clip.none,
//                               children: [
//                                 Container(
//                                   height: 163.h,
//                                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), image: DecorationImage(image: AssetImage(upComingList[index].imgae), fit: BoxFit.cover)),
//                                 ),
//                               ],
//                             ),
//                             16.h.verticalSpace,
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 10.w),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   4.h.verticalSpace,
//                                   Text(
//                                     "Service 01",
//                                     style: TextStyle(
//                                       fontSize: 22.sp,
//                                       fontWeight: bold,
//                                       color: themeColor,
//                                     ),
//                                   ),
//                                   12.h.verticalSpace,
//                                   Text(
//                                     "sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed ",
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       fontWeight: regular,
//                                       color: blackColor,
//                                     ),
//                                   ),
//                                   20.h.verticalSpace,
//                                   GestureDetector(
//                                     onTap: () {
//                                       Get.to(() => const JohnDoeGallery());
//                                     },
//                                     child: Center(
//                                       child: SizedBox(width: 166.w, height: 45.h, child: const Button1(title: "View Details")),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             )
//                           ]),
//                         );
//                       },
//                     ),
//                   ),
//                   40.h.verticalSpace,
//                   SizedBox(
//                     height: 380.h,
//                     width: Get.width,
//                     child: ListView.builder(
//                       padding: EdgeInsets.only(left: 30.w),
//                       clipBehavior: Clip.none,
//                       itemCount: upComingList.length,
//                       shrinkWrap: true,
//                       scrollDirection: Axis.horizontal,
//                       itemBuilder: (context, index) {
//                         return Container(
//                           margin: index == 0 ? null : EdgeInsets.only(left: 24.w),
//                           width: 288.w,
//                           decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: whiteColor, boxShadow: [
//                             BoxShadow(
//                               color: grayColor.withAlpha((0.4 * 255).round()),

//                               blurRadius: 12,
//                               offset: const Offset(4, 0), // changes position of shadow
//                             )
//                           ]),
//                           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                             Stack(
//                               clipBehavior: Clip.none,
//                               children: [
//                                 Container(
//                                   height: 163.h,
//                                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), image: DecorationImage(image: AssetImage(upComingList[index].imgae), fit: BoxFit.cover)),
//                                 ),
//                               ],
//                             ),
//                             16.h.verticalSpace,
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 10.w),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   4.h.verticalSpace,
//                                   Text(
//                                     "Service 01",
//                                     style: TextStyle(
//                                       fontSize: 22.sp,
//                                       fontWeight: bold,
//                                       color: themeColor,
//                                     ),
//                                   ),
//                                   12.h.verticalSpace,
//                                   Text(
//                                     "sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed ",
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       fontWeight: regular,
//                                       color: blackColor,
//                                     ),
//                                   ),
//                                   20.h.verticalSpace,
//                                   GestureDetector(
//                                     onTap: () {
//                                       Get.to(() => const JohnDoeGallery());
//                                     },
//                                     child: Center(
//                                       child: SizedBox(width: 166.w, height: 45.h, child: const Button1(title: "View Details")),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             )
//                           ]),
//                         );
//                       },
//                     ),
//                   ),
//                   40.verticalSpace,
//                 ]),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
