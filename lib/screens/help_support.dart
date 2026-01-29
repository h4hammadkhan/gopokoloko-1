import 'package:gopokoloko/controllers/help_and_support/help_and_support_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

class HelpSupport extends StatefulWidget {
  const HelpSupport({super.key});

  @override
  State<HelpSupport> createState() => _HelpSupportState();
}

class _HelpSupportState extends State<HelpSupport> {
  final SupportAboutAndPolicyController helpAndSupportController =
      Get.put(SupportAboutAndPolicyController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text(
          'Help Support',
          style:
              GoogleFonts.poppins(fontSize: 22.sp, fontWeight: FontWeight.bold),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Email Us At: ',
                    style: GoogleFonts.poppins(
                      fontSize: 22.sp,
                      color: const Color(0xffA30100),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'help@gopokoloko.com',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
              16.h.verticalSpace,
              Text(
                'Need assistance? Our dedicated support team is ready to help you with any questions or concerns. Reach out anytime for prompt and friendly service!',
                style: TextStyle(fontSize: 16.sp),
              ),
              32.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 58.w),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff667080),
                        ),
                      ),
                      4.h.verticalSpace,
                      NormalTextField(
                        text: 'Enter your name',
                        inputController:
                            helpAndSupportController.nameEditingController,
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "Name is required";
                          } else {
                            return null;
                          }
                        },
                      ),
                      24.h.verticalSpace,
                      const Text(
                        'Email',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      NormalTextField(
                        text: 'help@gopokoloko.com',
                        inputController:
                            helpAndSupportController.emailEditingController,
                        validator: (email) => emailValidator(email!),
                      ),
                      24.h.verticalSpace,
                      const Text(
                        'Message',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      NormalTextField(
                        text: 'Message',
                        maxLines: 4,
                        inputController:
                            helpAndSupportController.messageEditingController,
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "Message is required";
                          } else {
                            return null;
                          }
                        },
                      ),
                      24.h.verticalSpace,
                      Obx(() {
                        return GestureDetector(
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                              helpAndSupportController.createTicket();
                            }
                          },
                          child: Container(
                            height: 50.h,
                            width: 295.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: const Color(0xffA30100),
                            ),
                            child: helpAndSupportController.loading.value
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  )
                                : const Center(
                                    child: Text(
                                      'Submit',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 14),
                                    ),
                                  ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              66.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
