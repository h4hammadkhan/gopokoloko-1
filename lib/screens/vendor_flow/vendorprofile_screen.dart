// ignore_for_file: use_build_context_synchronously

import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/auth/createprofile.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:gopokoloko/models/vendormodels/vendor_get_ticket_models.dart';
import 'package:gopokoloko/screens/vendor_flow/tuickets_with_details.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/event_card.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';

class VendorProfileScreen extends StatefulWidget {
  const VendorProfileScreen({super.key});

  @override
  State<VendorProfileScreen> createState() => _VendorProfileScreenState();
}

class _VendorProfileScreenState extends State<VendorProfileScreen> {
  final uc = Get.put(UserDetailController());
  final gv = Get.put(GetVendorEventContrller());
  final tc = Get.put(GetVendorTicketController());

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );

  @override
  void initState() {
    super.initState();
    gv.fristScreen.value = true;
    tc.secondScreen.value = false;
    tc.pagingController = PagingController(firstPageKey: 1);
    tc.pagingController.addPageRequestListener((pageKey) {
      tc.getVendorTicketApiPag(pageKey: pageKey, context: context);
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getVendorApi();
    });
  }

  getVendorApi() async {
    await gv.getVendorProfileApi(context: context);
    await gv.getEventOwnListApi(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back_rounded,
            color: mgrey,
          ),
        ),
        surfaceTintColor: Colors.transparent,
        backgroundColor: whiteColor,
        centerTitle: true,
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Get.to(() => const CreatePeofile(
                    isEdit: true,
                  ));
            },
            child: Container(
              height: 30.h,
              width: 30.w,
              decoration: const BoxDecoration(
                color: Color(0xffFFFFFF),
                shape: BoxShape.circle,
                // boxShadow: [
                //   BoxShadow(blurRadius: 10.r, color: Colors.grey),
                // ]
              ),
              child: Image.asset(
                "assets/images/editprofile.png",
                scale: 4,
              ),
            ),
          ),
          16.w.horizontalSpace
        ],
      ),
      resizeToAvoidBottomInset: true,
      body: Obx(() {
        return gv.profileLoader.value
            ? Center(
                child: SizedBox(
                  height: 0.5.sh,
                  width: 1.sw,
                  child: Utils.spinkitFadingCircle,
                ),
              )
            : Stack(
                children: [
                  SizedBox(
                    height: Get.height,
                    width: Get.width,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 65.h,
                            width: 65.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                            ),
                            child: gv.vendorProfileData.value.profileImage ==
                                        null ||
                                    gv.vendorProfileData.value.profileImage ==
                                        ""
                                ? const LoaderImage(
                                    url:
                                        "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png",
                                    otherUrl: true,
                                  )
                                : LoaderImage(
                                    url: gv
                                        .vendorProfileData.value.profileImage!,
                                  ),
                          ),
                          Text(
                            gv.vendorProfileData.value.userName ?? "",
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: semiBold,
                                color: themeColor),
                          ),
                          5.h.verticalSpace,
                          Text(
                            gv.vendorProfileData.value.email ?? "",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor),
                          ),
                          5.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.phone,
                                color: blackColor,
                                size: 20.r,
                              ),
                              7.w.horizontalSpace,
                              Text(
                                "${gv.vendorProfileData.value.countryCode ?? ""}${gv.vendorProfileData.value.phoneNumber ?? ""}",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: regular,
                                  color: const Color(0xff03071D),
                                ),
                              )
                            ],
                          ),
                          5.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/Icon material-location-on.svg"),
                              7.w.horizontalSpace,
                              Container(
                                alignment: Alignment.center,
                                width: 0.7.sw,
                                child: Text(
                                  gv.addressstore.value,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: regular,
                                    color: const Color(0xff03071D),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                color:
                                    Colors.grey.withAlpha((0.5 * 255).round()),
                                blurRadius: 24,
                                spreadRadius: 0,
                                offset: const Offset(0, -4))
                          ],
                          color: whiteColor,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50.r),
                              topRight: Radius.circular(50.r))),
                      width: Get.width,
                      height: MediaQuery.of(context).size.height * 0.65,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 0.h, horizontal: 0),
                        child: Column(children: [
                          30.h.verticalSpace,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 30.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    gv.fristScreen.value = true;
                                    tc.secondScreen.value = false;
                                    gv.getEventOwnListApi(context: context);
                                  },
                                  child: Container(
                                    width: 161.w,
                                    height: 50.h,
                                    decoration: BoxDecoration(
                                        border: gv.fristScreen.value
                                            ? null
                                            : Border.all(
                                                width: 1, color: mborderColor),
                                        boxShadow: gv.fristScreen.value
                                            ? [
                                                BoxShadow(
                                                  color: themeColor.withAlpha(
                                                      (0.2 * 255).round()),
                                                  offset: const Offset(
                                                    5.0,
                                                    5.0,
                                                  ),
                                                  blurRadius: 15.0,
                                                  spreadRadius: 1.0,
                                                ), //BoxShadow
                                                //BoxShadow
                                              ]
                                            : [],
                                        color: gv.fristScreen.value
                                            ? themeColor
                                            : whiteColor,
                                        borderRadius:
                                            BorderRadius.circular(100.r)),
                                    child: Center(
                                      child: Text(
                                        "Events",
                                        style: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            color: gv.fristScreen.value
                                                ? mwhite
                                                : blackColor,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    gv.fristScreen.value = false;
                                    tc.secondScreen.value = true;
                                    // tc.getVendorTicketApi(context: context);
                                  },
                                  child: Container(
                                    width: 161.w,
                                    height: 50.h,
                                    decoration: BoxDecoration(
                                        border: tc.secondScreen.value
                                            ? null
                                            : Border.all(
                                                width: 1, color: mborderColor),
                                        boxShadow: tc.secondScreen.value
                                            ? [
                                                BoxShadow(
                                                  color: themeColor.withAlpha(
                                                      (0.2 * 255).round()),
                                                  offset: const Offset(
                                                    5.0,
                                                    5.0,
                                                  ),
                                                  blurRadius: 15.0,
                                                  spreadRadius: 1.0,
                                                ), //BoxShadow
                                                //BoxShadow
                                              ]
                                            : [],
                                        color: tc.secondScreen.value
                                            ? themeColor
                                            : whiteColor,
                                        borderRadius:
                                            BorderRadius.circular(100.r)),
                                    child: Center(
                                      child: Text(
                                        "Tickets",
                                        style: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            color: tc.secondScreen.value
                                                ? mwhite
                                                : blackColor,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          20.h.verticalSpace,
                          Visibility(
                            visible: gv.fristScreen.value,
                            child: Expanded(
                              child: Column(
                                children: [
                                  gv.getEventLoader.value
                                      ? Center(
                                          child: SizedBox(
                                            height: 0.5.sh,
                                            width: 1.sw,
                                            child: Utils.spinkitFadingCircle,
                                          ),
                                        )
                                      : gv.getEventOwnList.isEmpty
                                          ? SizedBox(
                                              height: 0.1.sh,
                                              child: const Center(
                                                child:
                                                    Text("No Events Available"),
                                              ),
                                            )
                                          : SizedBox(
                                              height: 0.53.sh,
                                              child: ListView.builder(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 20.w),
                                                clipBehavior: Clip.hardEdge,
                                                itemCount:
                                                    gv.getEventOwnList.length,
                                                shrinkWrap: true,
                                                itemBuilder: (context, index) {
                                                  final data =
                                                      gv.getEventOwnList[index];
                                                  return EventCard(
                                                    index: index,
                                                    cardData: data,
                                                    participantwidth: 0.65.sw,
                                                  );
                                                },
                                              ),
                                            ),
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: tc.secondScreen.value,
                            child: Column(
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 32.w),
                                  child: PagedListView<int,
                                          ModelForVendorGetTicket>(
                                      shrinkWrap: true,
                                      pagingController: tc.pagingController,
                                      builderDelegate:
                                          PagedChildBuilderDelegate(
                                        firstPageProgressIndicatorBuilder:
                                            (context) {
                                          return SizedBox(
                                            height: 142,
                                            child: Center(
                                              child: Utils.spinkitFadingCircle,
                                            ),
                                          );
                                        },
                                        firstPageErrorIndicatorBuilder:
                                            (context) {
                                          return Container(
                                            height: 142,
                                            alignment: Alignment.center,
                                            child: Text(tc
                                                .pagingController.error
                                                .toString()),
                                          );
                                        },
                                        newPageProgressIndicatorBuilder:
                                            (context) {
                                          return Center(
                                              child: Utils.spinkitFadingCircle);
                                        },
                                        itemBuilder: (context, item, index) {
                                          return GestureDetector(
                                            onTap: () {
                                              Get.to(
                                                  () => TicketsWithDetailScreen(
                                                        ticketid:
                                                            item.id.toString(),
                                                      ));
                                            },
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              height: 142,
                                              width: 380,
                                              decoration: const BoxDecoration(
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/images/ticketimage.png"),
                                                ),
                                              ),
                                              child: Column(
                                                children: [
                                                  13.verticalSpace,
                                                  Text(
                                                    formatDateFromString(
                                                        item.date!),
                                                    style: TextStyle(
                                                        fontSize: 14.sp,
                                                        color: themeColor,
                                                        fontWeight: medium),
                                                  ),
                                                  4.verticalSpace,
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: 85,
                                                        height: 85,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              item.totalSoldTickets
                                                                  .toString(),
                                                              style: TextStyle(
                                                                fontSize: 14.sp,
                                                                color:
                                                                    themeColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Sold",
                                                              style: TextStyle(
                                                                fontSize: 20.sp,
                                                                color:
                                                                    themeColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            5.verticalSpace,
                                                            Text(
                                                              "Tickets",
                                                              style: TextStyle(
                                                                fontSize: 10.sp,
                                                                color:
                                                                    themeColor,
                                                                fontWeight:
                                                                    semiBold,
                                                                height: 0.2,
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                      20.horizontalSpace,
                                                      Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: 85,
                                                        height: 85,
                                                        child: Text(
                                                          item.name.toString(),
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            color: themeColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                      ),
                                                      20.horizontalSpace,
                                                      SizedBox(
                                                        width: 85,
                                                        height: 85,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              item.time!,
                                                              style: TextStyle(
                                                                fontSize: 14.sp,
                                                                color:
                                                                    themeColor,
                                                                fontWeight:
                                                                    semiBold,
                                                                height: 1,
                                                              ),
                                                            ),
                                                            Text(
                                                              getTimeOfDayFromTimeString(
                                                                  item.time!),
                                                              style: TextStyle(
                                                                fontSize: 8.sp,
                                                                color:
                                                                    themeColor,
                                                                fontWeight:
                                                                    semiBold,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 130.w,
                                                              height: 15.h,
                                                              child: Text(
                                                                item.location!,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    TextStyle(
                                                                  fontSize:
                                                                      10.sp,
                                                                  color:
                                                                      themeColor,
                                                                  fontWeight:
                                                                      semiBold,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      )),
                                )
                              ],
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ],
              );
      }),
    );
  }
}
