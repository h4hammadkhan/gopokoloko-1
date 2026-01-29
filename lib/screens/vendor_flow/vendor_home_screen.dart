// ignore_for_file: avoid_print, non_constant_identifier_names, avoid_types_as_parameter_names
import 'package:avatar_stack/positions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/searchcontrollers/searchcontroller.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/screens/User%20Flow/filter_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/others_vendor_events.dart';
import 'package:gopokoloko/screens/vendor_flow/up_coming_event_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_bottom_nav_bar_screen.dart';
import 'package:gopokoloko/widgets/auth_textfield.dart';
import 'package:gopokoloko/widgets/event_card.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/no_event_widget.dart';
import 'package:gopokoloko/widgets/shimmer_widgets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:skeletonizer/skeletonizer.dart';

class VendorHomeScreen extends StatefulWidget {
  const VendorHomeScreen({super.key});

  @override
  State<VendorHomeScreen> createState() => _VendorHomeScreenState();
}

class _VendorHomeScreenState extends State<VendorHomeScreen> {
  final getVendorEventController = Get.put(GetVendorEventContrller());
  final bottomController = Get.put(VendorBottomBar());
  final subscriptionController = Get.put(SubscriptionController());

  final se = Get.put(SearchTextfieldController());
  final ce = Get.put(CreateEventController());
  @override
  void initState() {
    Get.put(SocketController());
    getVendorEventController.getCategoryHomeScreenApi(
        context: context, categorydata: "All");
    ce.getCreateCategoryApi();
    super.initState();
  }

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  @override
  Widget build(BuildContext context) {
    // print(ce.categories);
    // ce.priorityCategory.insert(
    //     0,
    //     CategoryListModel(
    //         createdAt: '', eventCategory: 'All', eventCategoryImage: 'sadas'));
    // ce.priorityCategory.insert(
    //     ce.priorityCategory.length,
    //     CategoryListModel(
    //         createdAt: '',
    //         eventCategory: 'Other',
    //         eventCategoryImage: 'sadas'));
    // print(ce.priorityCategory);

    // final cateGoryData = [{}, {}];
    // cateGoryData.insert(0, {'title': 'All', 'image': 'fdsfsd'});
    // cateGoryData.insert(3, {'other'})
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SizedBox(
        height: 1.sh,
        width: Get.width,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          physics: AlwaysScrollableScrollPhysics(),
          // clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              48.h.verticalSpace,
              Container(
                color: Colors.white,
                child: Obx(() => AuthTextField(
                      onSubmit: (Value) async {
                        if (Value.isNotEmpty) {
                          await se.searchVendorApi(
                              context: context, type: 'events');
                        }
                      },
                      controller: se.search.value,
                      widthh: 381.w,
                      maxlines: 1,
                      keyboard: TextInputType.name,
                      isPassword: false,
                      prefixIcon: GestureDetector(
                        onTap: () async {
                          await se.searchVendorApi(
                              context: context, type: 'events');
                        },
                        child: Image.asset(
                          "assets/images/search.png",
                          scale: 4,
                        ),
                      ),
                      hint: 'Search',
                      suffixIcon: GestureDetector(
                        onTap: () {
                          Get.to(() => const FilterScreen(
                                isfrompage: true,
                              ));
                        },
                        child: SvgPicture.asset(
                          "assets/images/Iconly-Light-Outline-Filter.svg",
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    )),
              ),
              24.h.verticalSpace,
              Obx(() => ce.categoryLoader.value
                  ? Skeletonizer(
                      enabled: ce.categoryLoader.value,
                      effect: ShimmerEffect(
                        baseColor: const Color.fromARGB(255, 214, 214, 214),
                      ),
                      child: CategoryShimmer(),
                    )
                  : SizedBox(
                      height: 120.h,
                      width: Get.width,
                      child: ListView.separated(
                        separatorBuilder: (context, index) {
                          return Container(
                            width: 10.w,
                          );
                        },
                        itemCount: ce.priorityCategory.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final data = ce.priorityCategory[index];
                          return GestureDetector(
                            onTap: () async {
                              getVendorEventController.selectedIndex(index);
                              if (index == 0) {
                                await getVendorEventController
                                    .getCategoryHomeScreenApi(
                                        context: context, categorydata: "All");
                              } else if (index == 4) {
                                Get.to(
                                  () => OthersVendorEvents(
                                    vendorEventContrller:
                                        getVendorEventController,
                                  ),
                                );
                              } else {
                                await getVendorEventController
                                    .getCategoryHomeScreenApi(
                                  context: context,
                                  categorydata: data.id!,
                                );
                              }
                            },
                            child: Obx(() => Container(
                                  width: 70.w,
                                  decoration: BoxDecoration(
                                      boxShadow: getVendorEventController
                                                  .selectedIndex.value ==
                                              index
                                          ? [
                                              BoxShadow(
                                                color: themeColor.withAlpha(
                                                    (0.2 * 255).round()),

                                                blurRadius: 12,
                                                offset: const Offset(4,
                                                    6), // changes position of shadow
                                              )
                                            ]
                                          : [],
                                      borderRadius:
                                          BorderRadius.circular(100.r),
                                      color: getVendorEventController
                                                  .selectedIndex.value ==
                                              index
                                          ? themeColor
                                          : const Color(0xff19246A)
                                              .withAlpha((0.05 * 255).round())),
                                  child: Column(children: [
                                    8.h.verticalSpace,
                                    if (data.eventCategory == 'All' ||
                                        data.eventCategory == 'Other')
                                      Container(
                                        height: 42.h,
                                        width: 42.w,
                                        decoration: const BoxDecoration(
                                            color: whiteColor,
                                            shape: BoxShape.circle),
                                        child: Image.asset(
                                          data.eventCategoryImage!,
                                          scale: 4,
                                        ),
                                      )
                                    else
                                      LoaderImage(
                                        height: 42.h,
                                        width: 42.w,
                                        url: data.eventCategoryImage!,
                                        boxfit: BoxFit.fitWidth,
                                      ),
                                    20.h.verticalSpace,
                                    Text(
                                      data.eventCategory!,
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: regular,
                                          color: getVendorEventController
                                                      .selectedIndex.value ==
                                                  index
                                              ? whiteColor
                                              : const Color(0xff19246A)
                                                  .withAlpha(
                                                      (0.4 * 255).round())),
                                    )
                                  ]),
                                )),
                          );
                        },
                      ),
                    )),
              25.h.verticalSpace,
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Upcoming Events",
                        style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: bold,
                            color: themeColor),
                      ),
                      if (getVendorEventController
                              .getEventCategoriesList.length >
                          2)
                        GestureDetector(
                          onTap: () async {
                            Get.to(() => const UpComingEventScreen());
                            await getVendorEventController
                                .getCategoryHomeScreenApi(
                                    context: context, categorydata: "All");
                          },
                          child: Text(
                            "View All",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: semiBold,
                                color: blackColor,
                                decoration: TextDecoration.underline),
                          ),
                        ),
                    ],
                  )),
              16.h.verticalSpace,
              Obx(
                () {
                  return getVendorEventController.getCategoryLoader.value
                      ? Skeletonizer(
                          enabled:
                              getVendorEventController.getCategoryLoader.value,
                          effect: ShimmerEffect(
                            baseColor: const Color.fromARGB(255, 214, 214, 214),
                          ),
                          child: UpCommingEventShimmer(),
                        )
                      : getVendorEventController.getEventCategoriesList.isEmpty
                          ? NoEventsWidget(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              onCreateEvent: () {
                                // Navigate to the event creation page
                                subscriptionController
                                    .checkSubscriptionStatus()
                                    .then((value) {
                                  if (value) {
                                    bottomController.itemSelect(3);
                                  } else {
                                    Get.defaultDialog(
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      title: "Subscription Required",
                                      titlePadding: EdgeInsets.only(top: 20.h),
                                      titleStyle: GoogleFonts.poppins(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xff03071D),
                                      ),
                                      content: SubscriptionPopUpContent(),
                                    );
                                  }
                                });
                              },
                            )
                          : ListView.builder(
                              clipBehavior: Clip.none,
                              itemCount: getVendorEventController
                                          .getEventCategoriesList.length >
                                      4
                                  ? 4
                                  : getVendorEventController
                                      .getEventCategoriesList.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              // scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final data = getVendorEventController
                                    .getEventCategoriesList[index];

                                return EventCard(
                                  participantwidth: 0.4.sw,
                                  cardData: data,
                                  index: index,
                                );
                              },
                            );
                },
              ),
              25.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
