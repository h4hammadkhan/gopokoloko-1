import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/help_and_support/help_and_support_controller.dart';
import 'package:gopokoloko/utils/constants.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  final SupportAboutAndPolicyController controller =
      Get.put(SupportAboutAndPolicyController());

  @override
  void initState() {
    controller.getPrivacyPolicyContent();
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
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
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
              child: const Text(
                'Privacy Policy',
                style: TextStyle(
                    fontSize: 22,
                    color: Color(0xffA30100),
                    fontWeight: FontWeight.w700),
              ),
            ),
            10.verticalSpace,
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
                        itemCount: controller.appContent.length,
                        physics: NeverScrollableScrollPhysics(),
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
