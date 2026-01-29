import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/buttons.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  Color themeColor = const Color.fromARGB(255, 226, 8, 8);
  final SubscriptionController subsController =
      Get.put(SubscriptionController());

  final CarouselSliderController carouselSliderController =
      CarouselSliderController();

  @override
  void initState() {
    subsController.fetchPackages();
    subsController.getMySubscription();
    super.initState();
  }

  // late var carouselSlider;
  @override
  Widget build(BuildContext context) {
    // List<Widget> cards = [
    //   subscriptionCard(true, "14.99", "1", "STANDARD PACKAGE", [
    //     "Cancel anytime",
    //     "Unlimited event creation and attendee engagement tools.",
    //     "Receive real-time notifications and manage updates easily",
    //     "Access advanced ticketing and financial tools seamlessly."
    //   ]),
    //   subscriptionCard(false, "99.99", "Yearly (Save 45%)", "PREMIUM PACKAGE", [
    // "Get all Monthly Plan features with significant savings.",
    // "Ideal for long-term planners seeking cost-effective solutions.",
    // "Simplify event management for an entire year hassle-free."
    //   ])
    // ];

    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(
          "Subscription",
          style: TextStyle(
              fontSize: 21.sp, fontWeight: bold, color: darktextColor),
        ),
      ),
      body: DisAllowIndicatorWidget(
        child: Obx(
          () {
            return subsController.fetchPackagesLoader.value
                ? Center(
                    child: Utils.spinkitFadingCircle,
                  )
                : subsController.fetchPackagesError.value.isNotEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Text(
                            subsController.fetchPackagesError.value.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CarouselSlider(
                            carouselController: carouselSliderController,
                            items: List.generate(
                              subsController.packages.length,
                              (index) => subscriptionCard(
                                  subsController.packages[index]
                                              .introductoryPrice !=
                                          null
                                      ? true
                                      : false,
                                  subsController.packages[index].priceInString,
                                  subsController
                                      .packages[index].subscriptionPeriod,
                                  // "Yearly (Save 45%)",
                                  subsController.packages[index].title
                                      .split('(')[0],
                                  subsController.packages[index]
                                              .subscriptionPeriod ==
                                          "P1Y"
                                      ? [
                                          "Get all Monthly Plan features with significant savings.",
                                          "Ideal for long-term planners seeking cost-effective solutions.",
                                          "Simplify event management for an entire year hassle-free."
                                        ]
                                      : [
                                          "Cancel anytime",
                                          "Unlimited event creation and attendee engagement tools.",
                                          "Receive real-time notifications and manage updates easily",
                                          "Access advanced ticketing and financial tools seamlessly."
                                        ],
                                  subsController.packages[index].isPurchased),
                            ),
                            options: CarouselOptions(
                              clipBehavior: Clip.none,
                              enlargeCenterPage: false,
                              enableInfiniteScroll: false,
                              onPageChanged: (index, reason) {
                                subsController.caroselCurrentIndex.value =
                                    index;
                              },
                              height: MediaQuery.of(context).size.height * 0.5,
                              enlargeFactor: 0.23.h,
                              enlargeStrategy: CenterPageEnlargeStrategy.height,
                            ),
                          ),
                          25.h.verticalSpace,
                          GestureDetector(
                            onTap: () {
                              subsController.purchasePackage(context);

                              // Get.to(() => const ConfirmBooking());
                            },
                            child: SizedBox(
                              height: 50.h,
                              width: 0.5.sw,
                              child: const Button1(
                                title: "Continue",
                              ),
                            ),
                          ),
                        ],
                      );
          },
        ),
      ),
    );
  }

  subscriptionCard(bool freeTrial, String price, String duration,
          String packageTitle, List<String> details, bool purchased) =>
      Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topRight,
        children: [
          Container(
            width: 322.w,
            height: 448.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withAlpha((0.3 * 255).round()),
                    blurRadius: 6,
                    spreadRadius: 2)
              ],
              borderRadius: BorderRadius.circular(30.r),
            ),
            padding: EdgeInsets.only(bottom: 0.h),
            child: Column(
              children: [
                Container(
                  width: 322.w,
                  height: 130.h,
                  decoration: BoxDecoration(
                      color: const Color(0xffA30100),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(30.r))),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        packageTitle,
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                                text: freeTrial ? '0' : price,
                                style: TextStyle(
                                    fontSize: 30.sp,
                                    fontWeight: FontWeight.bold)),
                            TextSpan(
                                text: freeTrial
                                    ? '/ For 1 Month'
                                    : '/${duration == "P1M" ? "Monthly" : "Yearly (Save 45%)"}',
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      freeTrial
                          ? Text(
                              '$price/Monthly After',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: whiteColor,
                              ),
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                ),
                Padding(
                    padding: EdgeInsets.all(20.r),
                    child: ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 242.w,
                                // height: 60.h,
                                child: Text(
                                  details[index],
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const Icon(Icons.check_circle_outline_outlined,
                                  color: Color(0xffA30100))
                            ],
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Column(
                            children: [
                              const Divider(),
                              20.verticalSpace,
                            ],
                          );
                        },
                        itemCount: details.length)),
              ],
            ),
          ),
          purchased
              ? Positioned(
                  child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle),
                    child: Icon(
                      Icons.check_rounded,
                      color: themeColor,
                    ),
                  ),
                ))
              : SizedBox.shrink(),
        ],
      );
}

class DisAllowIndicatorWidget extends StatelessWidget {
  final Widget child;

  const DisAllowIndicatorWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return NotificationListener<OverscrollIndicatorNotification>(
      onNotification: (OverscrollIndicatorNotification overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: child,
    );
  }
}
