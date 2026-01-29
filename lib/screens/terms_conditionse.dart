import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/help_and_support/help_and_support_controller.dart';
import 'package:gopokoloko/utils/constants.dart';

class TermsConditionse extends StatefulWidget {
  const TermsConditionse({super.key});

  @override
  State<TermsConditionse> createState() => _TermsConditionseState();
}

class _TermsConditionseState extends State<TermsConditionse> {
  final SupportAboutAndPolicyController controller =
      Get.put(SupportAboutAndPolicyController());

  @override
  void initState() {
    controller.getTermsAndServicesContent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(
          'Terms & Conditions',
          style: GoogleFonts.poppins(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            50.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Terms & Conditions',
                style: TextStyle(
                    fontSize: 22.sp,
                    color: const Color(0xffA30100),
                    fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Obx(() {
                return controller.loading.value
                    ? SizedBox(
                        height: 0.7.sh,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: themeColor,
                          ),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.appContent.length,
                        itemBuilder: (context, index) {
                          return Text(controller.appContent[index].toString());
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(
                            height: 5,
                          );
                        },
                      );
              }),
            )
          ],
        ),
      ),
    );
  }
}
