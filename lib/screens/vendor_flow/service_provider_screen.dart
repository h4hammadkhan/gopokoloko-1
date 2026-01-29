// import 'package:flutter/material.dart';
// import 'package:gopokoloko/screens/vendor_flow/service_provider_profile_screen.dart';

// import '../../staticData/upcoming_events_cart.dart';

// class ServiceProviderScreen extends StatefulWidget {
//   const ServiceProviderScreen({super.key});

//   @override
//   State<ServiceProviderScreen> createState() => _ServiceProviderScreenState();
// }

// class _ServiceProviderScreenState extends State<ServiceProviderScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           backgroundColor: whiteColor,
//           leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
//           centerTitle: true,
//           title: Text(
//             'Service Provider',
//             style: GoogleFonts.poppins(fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
//           ),
//         ),
//         backgroundColor: whiteColor,
//         body: ListView.builder(
//           padding: EdgeInsets.zero,
//           clipBehavior: Clip.hardEdge,
//           itemCount: upComingList.length,
//           shrinkWrap: true,
//           itemBuilder: (context, index) {
//             return GestureDetector(
//               onTap: () {
//                 Get.to(() => const ServiceProviderProfile());
//               },
//               child: Container(
//                 padding: EdgeInsets.all(25.r),
//                 margin: EdgeInsets.only(top: 20.h, left: 30.w, right: 30.w),
//                 width: 288.w,
//                 decoration: BoxDecoration(
//                   border: Border.all(width: 1, color: mblue.withAlpha((0.5 * 255).round())),
//                   borderRadius: BorderRadius.circular(30.r),
//                   color: whiteColor,
//                 ),
//                 child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   Row(
//                     children: [
//                       CircleAvatar(
//                         backgroundColor: Colors.transparent,
//                         radius: 45.r,
//                         child: Image.asset(
//                           "assets/images/Ellipse 121.png",
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       15.w.horizontalSpace,
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "John Doe",
//                               style: TextStyle(
//                                 fontSize: 17.sp,
//                                 fontWeight: semiBold,
//                                 color: themeColor,
//                               ),
//                             ),
//                             Text(
//                               "Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum",
//                               style: TextStyle(
//                                 fontSize: 14.sp,
//                                 fontWeight: regular,
//                                 color: grayColor,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ]),
//               ),
//             );
//           },
//         ));
//   }
// }
