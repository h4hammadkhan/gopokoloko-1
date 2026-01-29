// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

import '../navbar/controller.dart';

class ViewLocation extends StatefulWidget {
  const ViewLocation({super.key});

  @override
  State<ViewLocation> createState() => _ViewLocationState();
}

class _ViewLocationState extends State<ViewLocation> {
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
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
        title: Text(
          'View Location',
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Stack(
        children: [
          // GoogleMap(initialCameraPosition: _kGooglePlex),
          const GoogleMap(initialCameraPosition: _kGooglePlex),
          Column(
            children: [
              125.h.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  children: [
                    const NormalTextField(
                      text: 'Enter your location',
                    ),
                    12.w.horizontalSpace,
                    Container(
                      height: 50.h,
                      width: 50.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: const DecorationImage(
                            image: AssetImage("assets/images/mylocation.png"),
                            scale: 4),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // SizedBox(
              //   height: MediaQuery.of(context).size.height * .7,
              // ),
              const Icon(
                Icons.location_on_sharp,
                color: Color(0xffA30100),
                size: 50,
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  final controller = Get.put(BottomAppBarController());
                  controller.itemSelect(0);
                  // Get.to(() => const BottomAppbar3());
                },
                child: Container(
                  height: 50.h,
                  width: 318.w,
                  decoration: BoxDecoration(
                    color: const Color(0xffA30100),
                    border: Border.all(color: const Color(0xff19246a33)),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: const Center(
                    child: Text(
                      'Set Location',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ),
              ),
              70.h.verticalSpace,
            ],
          ),
        ],
      ),
    );
  }
}
