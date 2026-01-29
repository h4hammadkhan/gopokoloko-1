import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/vendor_flow/block_custom_dialog.dart';

class BlockedUser extends StatelessWidget {
  const BlockedUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Blocked User",
            style:
                GoogleFonts.poppins(fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Column(
        children: [
          customProfile(
            name: "Anna Baker",
            subtitle: "Speaker",
            ontap: () {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return BlockCustomDialog(
                        title: "Are you sure you want to\nunblock this user",
                        no: "No",
                        yes: "Yes",
                        noOnTap: () {},
                        yesonTap: () {
                          Get.close(1);
                        });
                  });
            },
            unlocktext: "Unblock",
          ),
          customProfile(
            name: "Anna Baker",
            subtitle: "Speaker",
            ontap: () {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return BlockCustomDialog(
                        title: "Are you sure you want to\nunblock this user",
                        no: "No",
                        yes: "Yes",
                        yesonTap: () {
                          Get.close(1);
                        });
                  });
            },
            unlocktext: "Unblock",
          ),
          customProfile(
            name: "Anna Baker",
            subtitle: "Speaker",
            ontap: () {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return BlockCustomDialog(
                        title: "Are you sure you want to\nunblock this user",
                        no: "No",
                        yes: "Yes",
                        noOnTap: () {},
                        yesonTap: () {
                          Get.close(1);
                        });
                  });
            },
            unlocktext: "Unblock",
          ),
        ],
      ),
    );
  }
}

Widget customProfile(
    {required String name,
    required String subtitle,
    required VoidCallback ontap,
    required String unlocktext}) {
  return ListTile(
    leading: Image.asset("assets/images/Ellipse 121.png"),
    title: Text(
      name,
      // "Anna Baker",
      style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600),
    ),
    subtitle: Text(
      subtitle,
      // "Speaker",
      style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400),
    ),
    trailing: GestureDetector(
      onTap: ontap,
      child: Container(
        height: 32.h,
        width: 76.w,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(
              0xff19246A,
            ),
          ),
          borderRadius: BorderRadius.circular(
            100.r,
          ),
        ),
        child: Center(
          child: Text(
            unlocktext,
            // "Unblock",
            style:
                GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    ),
  );
}
