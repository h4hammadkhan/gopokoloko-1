// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:gopokoloko/drawer/drawer.dart';
// import 'package:gopokoloko/navbar/controller.dart';

// class BottomAppbar3 extends StatefulWidget {
//   const BottomAppbar3({super.key});

//   @override
//   State<BottomAppbar3> createState() => _BottomAppbar3State();
// }

// class _BottomAppbar3State extends State<BottomAppbar3> {
//   final bottomController = Get.put(BottomAppBarController());

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) {},
//       child: GetBuilder(
//           init: bottomController,
//           builder: (controller) {
//             return Scaffold(
//               resizeToAvoidBottomInset: false,
//               drawer: const DrawerScreen(),
//               bottomSheet: buildMyNavBar3(context),
//               body: controller.bottomList[bottomController.count.value]['page'] as Widget,
//             );
//           }),
//     );
//   }

//   buildMyNavBar3(BuildContext context) {
//     return Container(
//       height: 100.h,
//       width: Get.width,
//       padding: EdgeInsets.symmetric(vertical: 10.r, horizontal: 14.r),
//       decoration: BoxDecoration(
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black,
//             spreadRadius: 2,
//             blurRadius: 30,
//             offset: Offset(0, 17), // changes position of shadow
//           ),
//         ],
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(20.r),
//           topRight: Radius.circular(
//             20.r,
//           ),
//         ),
//         color: Colors.black,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             bottomBarItem3(0),
//             bottomBarItem3(1),
//             bottomBarItem3(2),
//           ],
//         ),
//       ),
//     );
//   }

//   bottomBarItem3(index) {
//     return InkWell(
//       onTap: () {
//         bottomController.itemSelect(index);
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             bottomController.bottomList[index]['image'].toString(),
//             color: bottomController.count.value == index ? Colors.white : Colors.grey,
//             scale: 4,
//           ),
//           7.h.verticalSpace,
//           Text(
//             bottomController.bottomList[index]['text'].toString(),
//             style: TextStyle(
//               color: bottomController.count.value == index ? Colors.white : Colors.grey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   image(Image bottomList, {required Color color}) {}
// }
