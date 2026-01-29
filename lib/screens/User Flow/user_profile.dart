import 'dart:io';

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/auth/createprofile.dart';
import 'package:gopokoloko/controllers/memories_controller.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/screens/User%20Flow/edit_memories.dart';
import 'package:gopokoloko/screens/User%20Flow/qr_ticket_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/memories_video_player.dart';
import 'package:image_picker/image_picker.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:share_plus/share_plus.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  final uc = Get.put(UserDetailController());
  final getuser = Get.put(GetEventUserOfVendor());
  final memoriescontroller = Get.put(MemoriesController());
  final getticket = Get.put(PurchaseTicketController());
  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  final List<String> images = [
    'assets/images/memories.png',
    'assets/images/memories1.png',
    'assets/images/memories3.png',
    'assets/images/memories2.png',
    'assets/images/memories3.png',
    'assets/images/memories.png',
  ];
  int selectedIndex = 0;
  final ImagePicker imagePicker = ImagePicker();
  List<File> _selectedImages = [];
  int profileIndex = 0;

  get picker => null;
  Future<void> pickImages() async {
    List<XFile>? images = await ImagePicker().pickMultiImage();

    setState(() {
      _selectedImages = images.map((XFile image) => File(image.path)).toList();
    });
  }

  void removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  @override
  void initState() {
    getuser.getUserProfileApi(context: context);
    getuser.pagingController = PagingController(firstPageKey: 1);
    getuser.pagingController.addPageRequestListener((pageKey) {
      getuser.fetchgetUserUpcomingEventPaginationData(
          pageKey: pageKey, context: context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          leading: const GetBack(
            child: Icon(
              Icons.arrow_back_rounded,
              color: mgrey,
            ),
          ),
          centerTitle: true,
          title: Text(
            'Profile',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21.sp),
          ),
          actions: [
            GestureDetector(
              onTap: () {
                uc.saveEditForEditPage();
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
          backgroundColor: Colors.white,
        ),
        body: Obx(() {
          return getuser.profileLoader.value
              ? Center(
                  child: SizedBox(
                    height: 0.5.sh,
                    width: 1.sw,
                    child: Utils.spinkitFadingCircle,
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              LoaderImage(
                                  url: getuser
                                      .userProfileData.value.profileImage
                                      .toString()),
                              10.h.verticalSpace,
                              Text(
                                getuser.userProfileData.value.userName ?? "",
                                style: const TextStyle(
                                    fontSize: 17,
                                    color: Color(0xffA30100),
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                getuser.userProfileData.value.email ?? "",
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    color: const Color(0xff667080),
                                    fontWeight: FontWeight.normal),
                              ),
                              16.h.verticalSpace,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.call,
                                    size: 20,
                                  ),
                                  8.w.horizontalSpace,
                                  Text(
                                    "${getuser.userProfileData.value.countryCode ?? ""}${getuser.userProfileData.value.phoneNumber ?? ""}",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ],
                              ),
                              16.h.verticalSpace,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.location_on_sharp,
                                    color: Color(0xffA30100),
                                  ),
                                  8.w.horizontalSpace,
                                  Container(
                                    alignment: Alignment.center,
                                    width: 0.7.sw,
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      getuser.addressstore.value,
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          27.h.verticalSpace,
                          Container(
                            height: 0.70.sh,
                            decoration: BoxDecoration(
                              color: whiteColor,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey
                                      .withAlpha((0.4 * 255).round()),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(50.r),
                                topRight: Radius.circular(50.r),
                              ),
                            ),
                            child: Column(
                              children: [
                                20.h.verticalSpace,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    10.w.horizontalSpace,
                                    GestureDetector(
                                      onTap: () {
                                        getuser.profilescreen.value = 1;
                                      },
                                      child: Container(
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                          color:
                                              getuser.profilescreen.value == 1
                                                  ? const Color(
                                                      (0xff19246A),
                                                    )
                                                  : Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withAlpha(
                                                  (0.4 * 255).round()),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w),
                                          child: Center(
                                            child: Text(
                                              'Attending Events',
                                              style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: getuser.profilescreen
                                                              .value ==
                                                          1
                                                      ? Colors.white
                                                      : Colors.black),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    16.w.horizontalSpace,
                                    GestureDetector(
                                      onTap: () {
                                        getuser.profilescreen.value = 2;
                                        getticket.getPurchaseTicket(
                                            context: context);
                                      },
                                      child: Container(
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                          color:
                                              getuser.profilescreen.value == 2
                                                  ? const Color(
                                                      (0xff19246A),
                                                    )
                                                  : Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withAlpha(
                                                  (0.4 * 255).round()),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w),
                                          child: Center(
                                            child: Text(
                                              'Tickets',
                                              style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: getuser.profilescreen
                                                              .value ==
                                                          2
                                                      ? Colors.white
                                                      : Colors.black),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    16.w.horizontalSpace,
                                    GestureDetector(
                                      onTap: () {
                                        getuser.profilescreen.value = 3;
                                        memoriescontroller.getMemoriesListApi(
                                            context: context);
                                      },
                                      child: Container(
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                          color:
                                              getuser.profilescreen.value == 3
                                                  ? const Color(
                                                      (0xff19246A),
                                                    )
                                                  : Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withAlpha(
                                                  (0.4 * 255).round()),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16.w),
                                            child: Text(
                                              'Memories',
                                              style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: getuser.profilescreen
                                                              .value ==
                                                          3
                                                      ? Colors.white
                                                      : Colors.black),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    10.w.horizontalSpace,
                                  ],
                                ),
                                24.h.verticalSpace,
                                SizedBox(
                                  height: 0.55.sh,
                                  child: getuser.profilescreen.value == 1
                                      ? Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 32.w),
                                          child: PagedListView<int,
                                                  GetVendorEventUserCategoryModel>(
                                              shrinkWrap: true,
                                              pagingController:
                                                  getuser.pagingController,
                                              builderDelegate:
                                                  PagedChildBuilderDelegate(
                                                firstPageProgressIndicatorBuilder:
                                                    (context) {
                                                  return SizedBox(
                                                    height: 0.8.sh,
                                                    child: Center(
                                                      child: Utils
                                                          .spinkitFadingCircle,
                                                    ),
                                                  );
                                                },
                                                firstPageErrorIndicatorBuilder:
                                                    (context) {
                                                  return Container(
                                                    height: 0.8.sh,
                                                    alignment: Alignment.center,
                                                    child: Text(getuser
                                                        .pagingController.error
                                                        .toString()),
                                                  );
                                                },
                                                newPageProgressIndicatorBuilder:
                                                    (context) {
                                                  return Center(
                                                      child: Utils
                                                          .spinkitFadingCircle);
                                                },
                                                itemBuilder:
                                                    (context, item, index) {
                                                  return Container(
                                                    margin: EdgeInsets.only(
                                                        bottom: 24.h),
                                                    width: 288.w,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20.r),
                                                        color: whiteColor,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: grayColor
                                                                .withAlpha((0.4 *
                                                                        255)
                                                                    .round()),

                                                            blurRadius: 12,
                                                            offset: const Offset(
                                                                4,
                                                                0), // changes position of shadow
                                                          )
                                                        ]),
                                                    child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Stack(
                                                            clipBehavior:
                                                                Clip.none,
                                                            children: [
                                                              LoaderImage(
                                                                width: 1.sw,
                                                                url: item.media!
                                                                        .isNotEmpty
                                                                    ? item
                                                                        .media![
                                                                            0]
                                                                        .path!
                                                                    : "",
                                                                height: 163.h,
                                                                borderRadius:
                                                                    20,
                                                              ),
                                                              Positioned(
                                                                bottom: -20,
                                                                right: 0,
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    Share.share(
                                                                        'This is some text to share.');
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    margin: EdgeInsets
                                                                        .all(15
                                                                            .r),
                                                                    height:
                                                                        32.h,
                                                                    width: 32.w,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      color:
                                                                          themeColor,
                                                                      border: Border.all(
                                                                          width:
                                                                              2,
                                                                          color:
                                                                              whiteColor),
                                                                    ),
                                                                    child:
                                                                        Center(
                                                                      child: SvgPicture
                                                                          .asset(
                                                                        "assets/images/Path 2636.svg",
                                                                        height:
                                                                            18.h,
                                                                        width:
                                                                            18.w,
                                                                        fit: BoxFit
                                                                            .scaleDown,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          16.h.verticalSpace,
                                                          Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        10.w),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  '${formatDateFromString(item.date!)} - ${item.time}',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        regular,
                                                                    color: const Color(
                                                                        0xff667080),
                                                                  ),
                                                                ),
                                                                4.h.verticalSpace,
                                                                Text(
                                                                  item.name!,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        22.sp,
                                                                    fontWeight:
                                                                        bold,
                                                                    color:
                                                                        themeColor,
                                                                  ),
                                                                ),
                                                                7.h.verticalSpace,
                                                                Row(
                                                                  children: [
                                                                    SvgPicture
                                                                        .asset(
                                                                            "assets/images/Icon material-location-on.svg"),
                                                                    7.w.horizontalSpace,
                                                                    SizedBox(
                                                                      width:
                                                                          220.w,
                                                                      child:
                                                                          Text(
                                                                        item.location!,
                                                                        style:
                                                                            TextStyle(
                                                                          fontSize:
                                                                              14.sp,
                                                                          fontWeight:
                                                                              regular,
                                                                          color:
                                                                              const Color(0xff03071D),
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                12.h.verticalSpace,
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text(
                                                                      "${item.eventParticipants!.length} joined",
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontWeight:
                                                                            regular,
                                                                        color:
                                                                            grayColor,
                                                                      ),
                                                                    ),
                                                                    // .horizontalSpace,
                                                                    SizedBox(
                                                                      width: (item.eventParticipants!.length == 1 ||
                                                                              item.eventParticipants!.length == 2)
                                                                          ? 40
                                                                          : 60,
                                                                      child:
                                                                          Row(
                                                                        children: [
                                                                          item.eventParticipants != null && item.eventParticipants!.isNotEmpty
                                                                              ? Expanded(
                                                                                  child: AvatarStack(
                                                                                    settings: RestrictedAmountPositions(
                                                                                      maxAmountItems: 3, // Limit to 3 avatars
                                                                                      minCoverage: 0.5, // Adjust to control overlap
                                                                                    ),
                                                                                    height: 28.h,
                                                                                    avatars: [
                                                                                      for (var participant in item.eventParticipants!)
                                                                                        if (participant.user?.profileImage != null) NetworkImage("${AppUrl.imageUrl}${participant.user!.profileImage}")
                                                                                    ],
                                                                                  ),
                                                                                )
                                                                              : const SizedBox.shrink(),
                                                                        ],
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                                10.h.verticalSpace,
                                                                Center(
                                                                    child:
                                                                        SizedBox(
                                                                  height: 36.h,
                                                                  width: 172.w,
                                                                  child:
                                                                      const Button1(
                                                                    title:
                                                                        "Attending",
                                                                    color: Color(
                                                                        0xff19246A),
                                                                  ),
                                                                )),
                                                                10.h.verticalSpace,
                                                              ],
                                                            ),
                                                          )
                                                        ]),
                                                  );
                                                },
                                              )),
                                        )
                                      : getuser.profilescreen.value == 3
                                          ? Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 24.w),
                                              child:
                                                  memoriescontroller
                                                          .memorieslistloader
                                                          .value
                                                      ? SizedBox(
                                                          height: 0.8.sh,
                                                          child: Center(
                                                            child: Utils
                                                                .spinkitFadingCircle,
                                                          ),
                                                        )
                                                      : memoriescontroller
                                                              .memoriesList
                                                              .isEmpty
                                                          ? SizedBox(
                                                              height: 0.8.sh,
                                                              child:
                                                                  const Center(
                                                                child: Text(
                                                                    "No memories available"),
                                                              ),
                                                            )
                                                          : Column(
                                                              children: [
                                                                GridView
                                                                    .builder(
                                                                  itemCount:
                                                                      memoriescontroller
                                                                          .memoriesList
                                                                          .length,
                                                                  shrinkWrap:
                                                                      true,
                                                                  physics:
                                                                      const NeverScrollableScrollPhysics(),
                                                                  gridDelegate:
                                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                                    crossAxisCount:
                                                                        2,
                                                                    crossAxisSpacing:
                                                                        24.w,
                                                                    mainAxisSpacing:
                                                                        10.h,
                                                                    childAspectRatio:
                                                                        selectedIndex ==
                                                                                selectedIndex
                                                                            ? 0.6
                                                                            : 0.4,
                                                                  ),
                                                                  itemBuilder:
                                                                      (context,
                                                                          index) {
                                                                    final data =
                                                                        memoriescontroller
                                                                            .memoriesList[index];
                                                                    return GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        memoriescontroller.onSelectItem(
                                                                            url:
                                                                                data.media!.path!);
                                                                        Get.to(
                                                                          () =>
                                                                              EditMemories(
                                                                            memoryid:
                                                                                data.id!,
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding: selectedIndex ==
                                                                                index
                                                                            ? const EdgeInsets.all(8.0)
                                                                            : EdgeInsets.zero,
                                                                        child: isVideoUrl(data.media!.path!)
                                                                            ? Stack(
                                                                                alignment: Alignment.center,
                                                                                children: [
                                                                                  MemoriesVideoPlayer(
                                                                                    url: data.media!.path!,
                                                                                  ),
                                                                                  const Icon(
                                                                                    Icons.play_circle_filled_rounded,
                                                                                    size: 40,
                                                                                    color: Colors.white,
                                                                                  )
                                                                                ],
                                                                              )
                                                                            : Container(
                                                                                decoration: BoxDecoration(
                                                                                  borderRadius: BorderRadius.circular(20.r),
                                                                                  color: const Color.fromARGB(255, 214, 214, 214),
                                                                                  border: Border.all(
                                                                                    color: Colors.black,
                                                                                    width: 1,
                                                                                  ),
                                                                                ),
                                                                                child: LoaderImage(
                                                                                  url: data.media!.path!,
                                                                                  borderRadius: 20,
                                                                                  width: 179.w,
                                                                                  height: 267.h,
                                                                                ),
                                                                              ),
                                                                      ),
                                                                    );

                                                                    // return GestureDetector(
                                                                    //   onTap: () {
                                                                    //     setState(() {
                                                                    //       selectedIndex = index;
                                                                    //     });
                                                                    //     Get.to(() => const MemoriesVideoScreen());
                                                                    //   },
                                                                    //   child: Padding(
                                                                    //     padding: selectedIndex == index ? const EdgeInsets.all(8.0) : EdgeInsets.zero,
                                                                    //     child: Container(
                                                                    //         width: 179.w,
                                                                    //         height: 267.h,
                                                                    //         decoration: BoxDecoration(
                                                                    //             borderRadius: BorderRadius.circular(20.r),
                                                                    //             image: DecorationImage(
                                                                    //                 image: AssetImage(
                                                                    //                   _images[index].toString(),
                                                                    //                 ),
                                                                    //                 fit: BoxFit.cover)),
                                                                    //         child: const Icon(
                                                                    //           Icons.play_circle_filled_rounded,
                                                                    //           size: 40,
                                                                    //           color: Colors.white,
                                                                    //         )),
                                                                    //   ),
                                                                    // );
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                            )
                                          : getticket
                                                  .getPurchaseLoaderTicket.value
                                              ? SizedBox(
                                                  height: 0.5.sh,
                                                  width: 1.sw,
                                                  child:
                                                      Utils.spinkitFadingCircle,
                                                )
                                              : getticket
                                                      .getBoughtTicket.isEmpty
                                                  ? SizedBox(
                                                      height: 0.5.sh,
                                                      width: 1.sw,
                                                      child: const Center(
                                                          child: Text(
                                                              "No tickets of events")),
                                                    )
                                                  : ListView.builder(
                                                      itemCount: getticket
                                                          .getBoughtTicket
                                                          .length,
                                                      shrinkWrap: true,
                                                      // physics: const NeverScrollableScrollPhysics(),
                                                      itemBuilder:
                                                          (context, index) {
                                                        final data = getticket
                                                                .getBoughtTicket[
                                                            index];
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      20),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              Get.to(() =>
                                                                  QrTicketScreen(
                                                                    eventdata:
                                                                        data,
                                                                  ));
                                                            },
                                                            child: Container(
                                                              margin:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          5),
                                                              height: 142,
                                                              width: 380,
                                                              decoration:
                                                                  const BoxDecoration(
                                                                image:
                                                                    DecorationImage(
                                                                  image: AssetImage(
                                                                      "assets/images/ticketimage.png"),
                                                                ),
                                                              ),
                                                              child: Column(
                                                                children: [
                                                                  13.verticalSpace,
                                                                  Text(
                                                                    formatDateFromString(data
                                                                        .event!
                                                                        .date!),
                                                                    style: TextStyle(
                                                                        fontSize: 14
                                                                            .sp,
                                                                        color:
                                                                            themeColor,
                                                                        fontWeight:
                                                                            medium),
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
                                                                        width:
                                                                            85,
                                                                        height:
                                                                            85,
                                                                        child:
                                                                            Column(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            Text(
                                                                              data.count.toString(),
                                                                              style: TextStyle(
                                                                                fontSize: 20.sp,
                                                                                color: themeColor,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              "Tickets",
                                                                              style: TextStyle(
                                                                                fontSize: 10.sp,
                                                                                color: themeColor,
                                                                                fontWeight: semiBold,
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
                                                                        width:
                                                                            85,
                                                                        height:
                                                                            85,
                                                                        child:
                                                                            Text(
                                                                          data.event!
                                                                              .name
                                                                              .toString(),
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                16.sp,
                                                                            color:
                                                                                themeColor,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                        ),
                                                                      ),
                                                                      20.horizontalSpace,
                                                                      SizedBox(
                                                                        width:
                                                                            85,
                                                                        height:
                                                                            85,
                                                                        child:
                                                                            Column(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            Text(
                                                                              data.event!.time!,
                                                                              style: TextStyle(
                                                                                fontSize: 14.sp,
                                                                                color: themeColor,
                                                                                fontWeight: semiBold,
                                                                                height: 1,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              getTimeOfDayFromTimeString(data.event!.time!),
                                                                              style: TextStyle(
                                                                                fontSize: 8.sp,
                                                                                color: themeColor,
                                                                                fontWeight: semiBold,
                                                                              ),
                                                                            ),
                                                                            SizedBox(
                                                                              width: 130.w,
                                                                              height: 15.h,
                                                                              child: Text(
                                                                                data.event!.location!,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: TextStyle(
                                                                                  fontSize: 10.sp,
                                                                                  color: themeColor,
                                                                                  fontWeight: semiBold,
                                                                                ),
                                                                                textAlign: TextAlign.center,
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
                                                          ),
                                                        );
                                                      },
                                                    ),

                                  // ListView.builder(
                                  //   itemCount: 20,
                                  //   shrinkWrap: true,
                                  //   itemBuilder: (context, index) {
                                  //     return
                                  //     // Container(
                                  //     //   width: 100,
                                  //     //   height: 100,
                                  //     //   color: Colors.amber,
                                  //     //   margin: const EdgeInsets.all(10),
                                  //     // );
                                  //   },
                                  // ),
                                ),
                                // getuser.profilescreen.value == 1
                                //     ? Padding(
                                //         padding: EdgeInsets.symmetric(horizontal: 32.w),
                                //         child: getuser.upcomingEventLoader.value
                                //             ? SizedBox(
                                //                 height: 0.5.sh,
                                //                 width: 1.sw,
                                //                 child: Utils.spinkit,
                                //               )
                                //             : getuser.getUpcomingUserEvent.isEmpty
                                //                 ? SizedBox(
                                //                     height: 0.5.sh,
                                //                     width: 1.sw,
                                //                     child: const Text("No Upcoming events"),
                                //                   )
                                //                 : ListView.builder(
                                //                     physics: const NeverScrollableScrollPhysics(),
                                //                     clipBehavior: Clip.none,
                                //                     itemCount: getuser.getUpcomingUserEvent.length,
                                //                     shrinkWrap: true,
                                //                     scrollDirection: Axis.vertical,
                                //                     itemBuilder: (context, index) {
                                //                       final data = getuser.getUpcomingUserEvent[index];
                                //                       return Container(
                                //                         margin: EdgeInsets.only(bottom: 24.h),
                                //                         width: 288.w,
                                //                         decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: whiteColor, boxShadow: [
                                //                           BoxShadow(
                                //                             color: grayColor.withAlpha((0.4 * 255).round()),

                                //                             blurRadius: 12,
                                //                             offset: const Offset(4, 0), // changes position of shadow
                                //                           )
                                //                         ]),
                                //                         child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                //                           Stack(
                                //                             clipBehavior: Clip.none,
                                //                             children: [
                                //                               // Container(
                                //                               //   height: 163.h,
                                //                               //   decoration: BoxDecoration(
                                //                               //       borderRadius: BorderRadius.circular(20.r),
                                //                               //       image: DecorationImage(image: AssetImage(upComingList[index].imgae), fit: BoxFit.cover)),
                                //                               //   child: Row(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                //                               //     Container(
                                //                               //       margin: EdgeInsets.all(15.r),
                                //                               //       height: 32.h,
                                //                               //       width: 32.w,
                                //                               //       decoration: const BoxDecoration(
                                //                               //         shape: BoxShape.circle,
                                //                               //         color: whiteColor,
                                //                               //       ),
                                //                               //       child: Center(
                                //                               //         child: SvgPicture.asset(
                                //                               //           "assets/images/Path 2635.svg",
                                //                               //           height: 18.h,
                                //                               //           width: 18.w,
                                //                               //           fit: BoxFit.scaleDown,
                                //                               //         ),
                                //                               //       ),
                                //                               //     ),
                                //                               //   ]),
                                //                               // ),
                                //                               LoaderImage(
                                //                                 width: 1.sw,
                                //                                 url: data.media!.isNotEmpty ? data.media![0].path! : "",
                                //                                 height: 163.h,
                                //                                 borderRadius: 20,
                                //                               ),
                                //                               Positioned(
                                //                                 bottom: -20,
                                //                                 right: 0,
                                //                                 child: Container(
                                //                                   margin: EdgeInsets.all(15.r),
                                //                                   height: 32.h,
                                //                                   width: 32.w,
                                //                                   decoration: BoxDecoration(
                                //                                     shape: BoxShape.circle,
                                //                                     color: themeColor,
                                //                                     border: Border.all(width: 2, color: whiteColor),
                                //                                   ),
                                //                                   child: Center(
                                //                                     child: SvgPicture.asset(
                                //                                       "assets/images/Path 2636.svg",
                                //                                       height: 18.h,
                                //                                       width: 18.w,
                                //                                       fit: BoxFit.scaleDown,
                                //                                     ),
                                //                                   ),
                                //                                 ),
                                //                               )
                                //                             ],
                                //                           ),
                                //                           16.h.verticalSpace,
                                //                           Padding(
                                //                             padding: EdgeInsets.symmetric(horizontal: 10.w),
                                //                             child: Column(
                                //                               crossAxisAlignment: CrossAxisAlignment.start,
                                //                               children: [
                                //                                 Text(
                                //                                   '${formatDateFromString(data.date!)} - ${data.time}',
                                //                                   style: TextStyle(
                                //                                     fontSize: 14.sp,
                                //                                     fontWeight: regular,
                                //                                     color: const Color(0xff667080),
                                //                                   ),
                                //                                 ),
                                //                                 4.h.verticalSpace,
                                //                                 Text(
                                //                                   data.name!,
                                //                                   style: TextStyle(
                                //                                     fontSize: 22.sp,
                                //                                     fontWeight: bold,
                                //                                     color: themeColor,
                                //                                   ),
                                //                                 ),
                                //                                 7.h.verticalSpace,
                                //                                 Row(
                                //                                   children: [
                                //                                     SvgPicture.asset("assets/images/Icon material-location-on.svg"),
                                //                                     7.w.horizontalSpace,
                                //                                     SizedBox(
                                //                                       width: 220.w,
                                //                                       child: Text(
                                //                                         data.location!,
                                //                                         style: TextStyle(
                                //                                           fontSize: 14.sp,
                                //                                           fontWeight: regular,
                                //                                           color: const Color(0xff03071D),
                                //                                           overflow: TextOverflow.ellipsis,
                                //                                         ),
                                //                                       ),
                                //                                     ),
                                //                                   ],
                                //                                 ),
                                //                                 12.h.verticalSpace,
                                //                                 Row(
                                //                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //                                   children: [
                                //                                     Text(
                                //                                       "56 joined",
                                //                                       style: TextStyle(
                                //                                         fontSize: 14.sp,
                                //                                         fontWeight: regular,
                                //                                         color: grayColor,
                                //                                       ),
                                //                                     ),
                                //                                     const Spacer(),
                                //                                     Expanded(
                                //                                       child: AvatarStack(
                                //                                         settings: settings,
                                //                                         height: 28.h,
                                //                                         avatars: [
                                //                                           for (var n = 0; n < 10; n++)
                                //                                             const AssetImage(
                                //                                               "assets/images/Ellipse 121.png",
                                //                                             )
                                //                                         ],
                                //                                       ),
                                //                                     ),
                                //                                   ],
                                //                                 ),
                                //                                 10.h.verticalSpace,
                                //                                 Center(child: SizedBox(height: 36.h, width: 172.w, child: const Button1(title: "Attending"))),
                                //                                 10.h.verticalSpace,
                                //                               ],
                                //                             ),
                                //                           )
                                //                         ]),
                                //                       );
                                //                     },
                                //                   ),
                                //       )
                                //     : profileIndex == 3
                                //         ? Padding(
                                //             padding: EdgeInsets.symmetric(horizontal: 24.w),
                                //             child: Column(
                                //               children: [
                                //                 GridView.builder(
                                //                   itemCount: _images.length,
                                //                   shrinkWrap: true,
                                //                   physics: const NeverScrollableScrollPhysics(),
                                //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                //                     crossAxisCount: 2,
                                //                     crossAxisSpacing: 24.w,
                                //                     mainAxisSpacing: 10.h,
                                //                     childAspectRatio: selectedIndex == selectedIndex ? 0.6 : 0.4,
                                //                   ),
                                //                   itemBuilder: (context, index) {
                                //                     return GestureDetector(
                                //                       onTap: () {
                                //                         setState(() {
                                //                           selectedIndex = index;
                                //                         });
                                //                         Get.to(() => const MemoriesVideoScreen());
                                //                       },
                                //                       child: Padding(
                                //                         padding: selectedIndex == index ? const EdgeInsets.all(8.0) : EdgeInsets.zero,
                                //                         child: Container(
                                //                             width: 179.w,
                                //                             height: 267.h,
                                //                             decoration: BoxDecoration(
                                //                                 borderRadius: BorderRadius.circular(20.r),
                                //                                 image: DecorationImage(
                                //                                     image: AssetImage(
                                //                                       _images[index].toString(),
                                //                                     ),
                                //                                     fit: BoxFit.cover)),
                                //                             child: const Icon(
                                //                               Icons.play_circle_filled_rounded,
                                //                               size: 40,
                                //                               color: Colors.white,
                                //                             )),
                                //                       ),
                                //                     );
                                //                   },
                                //                 ),
                                //               ],
                                //             ),
                                //           )
                                //         : getticket.getPurchaseLoaderTicket.value
                                //             ? SizedBox(
                                //                 height: 0.5.sh,
                                //                 width: 1.sw,
                                //                 child: Utils.spinkit,
                                //               )
                                //             : getticket.getBoughtTicket.isEmpty
                                //                 ? SizedBox(
                                //                     height: 0.5.sh,
                                //                     width: 1.sw,
                                //                     child: const Text("No tickets of events"),
                                //                   )
                                //                 : ListView.builder(
                                //                     itemCount: getticket.getBoughtTicket.length,
                                //                     shrinkWrap: true,
                                //                     physics: const NeverScrollableScrollPhysics(),
                                //                     itemBuilder: (context, index) {
                                //                       final data = getticket.getBoughtTicket[index];
                                //                       return Padding(
                                //                         padding: const EdgeInsets.symmetric(horizontal: 20),
                                //                         child: GestureDetector(
                                //                           onTap: () {
                                //                             Get.to(() => QrTicketScreen(
                                //                                   eventdata: data,
                                //                                 ));
                                //                           },
                                //                           child: Container(
                                //                             margin: const EdgeInsets.symmetric(vertical: 5),
                                //                             height: 142,
                                //                             width: 380,
                                //                             decoration: const BoxDecoration(
                                //                               image: DecorationImage(
                                //                                 image: AssetImage("assets/images/ticketimage.png"),
                                //                               ),
                                //                             ),
                                //                             child: Column(
                                //                               children: [
                                //                                 13.verticalSpace,
                                //                                 Text(
                                //                                   formatDateFromString(data.event!.date!),
                                //                                   style: TextStyle(fontSize: 14.sp, color: themeColor, fontWeight: medium),
                                //                                 ),
                                //                                 4.verticalSpace,
                                //                                 Row(
                                //                                   mainAxisAlignment: MainAxisAlignment.center,
                                //                                   children: [
                                //                                     Container(
                                //                                       alignment: Alignment.center,
                                //                                       width: 85,
                                //                                       height: 85,
                                //                                       child: Column(
                                //                                         mainAxisAlignment: MainAxisAlignment.center,
                                //                                         children: [
                                //                                           // Text(
                                //                                           //   data.ticketCount,
                                //                                           //   style: TextStyle(
                                //                                           //     fontSize: 12.sp,
                                //                                           //     color: themeColor,
                                //                                           //     fontWeight: semiBold,
                                //                                           //     height: 0.1,
                                //                                           //   ),
                                //                                           // ),
                                //                                           // Text(
                                //                                           //   data.ticketType,
                                //                                           //   style: TextStyle(
                                //                                           //     fontSize: 20.sp,
                                //                                           //     color: themeColor,
                                //                                           //     fontWeight: FontWeight.bold,
                                //                                           //   ),
                                //                                           // ),
                                //                                           Text(
                                //                                             data.count.toString(),
                                //                                             style: TextStyle(
                                //                                               fontSize: 20.sp,
                                //                                               color: themeColor,
                                //                                               fontWeight: FontWeight.bold,
                                //                                             ),
                                //                                           ),
                                //                                           Text(
                                //                                             "Tickets",
                                //                                             style: TextStyle(
                                //                                               fontSize: 10.sp,
                                //                                               color: themeColor,
                                //                                               fontWeight: semiBold,
                                //                                               height: 0.2,
                                //                                             ),
                                //                                           )
                                //                                         ],
                                //                                       ),
                                //                                     ),
                                //                                     20.horizontalSpace,
                                //                                     Container(
                                //                                       alignment: Alignment.center,
                                //                                       width: 85,
                                //                                       height: 85,
                                //                                       child: Text(
                                //                                         data.event!.name.toString(),
                                //                                         style: TextStyle(
                                //                                           fontSize: 16.sp,
                                //                                           color: themeColor,
                                //                                           fontWeight: FontWeight.bold,
                                //                                         ),
                                //                                         textAlign: TextAlign.center,
                                //                                       ),
                                //                                     ),
                                //                                     20.horizontalSpace,
                                //                                     SizedBox(
                                //                                       width: 85,
                                //                                       height: 85,
                                //                                       child: Column(
                                //                                         mainAxisAlignment: MainAxisAlignment.center,
                                //                                         children: [
                                //                                           Text(
                                //                                             data.event!.time!,
                                //                                             style: TextStyle(
                                //                                               fontSize: 14.sp,
                                //                                               color: themeColor,
                                //                                               fontWeight: semiBold,
                                //                                               height: 1,
                                //                                             ),
                                //                                           ),
                                //                                           Text(
                                //                                             getTimeOfDayFromTimeString(data.event!.time!),
                                //                                             style: TextStyle(
                                //                                               fontSize: 8.sp,
                                //                                               color: themeColor,
                                //                                               fontWeight: semiBold,
                                //                                             ),
                                //                                           ),
                                //                                           SizedBox(
                                //                                             width: 130.w,
                                //                                             height: 15.h,
                                //                                             child: Text(
                                //                                               data.event!.location!,
                                //                                               overflow: TextOverflow.ellipsis,
                                //                                               style: TextStyle(
                                //                                                 fontSize: 10.sp,
                                //                                                 color: themeColor,
                                //                                                 fontWeight: semiBold,
                                //                                               ),
                                //                                               textAlign: TextAlign.center,
                                //                                             ),
                                //                                           ),
                                //                                         ],
                                //                                       ),
                                //                                     ),
                                //                                   ],
                                //                                 )
                                //                               ],
                                //                             ),
                                //                           ),
                                //                         ),
                                //                       );
                                //                     },
                                //                   ),
                                // 70.h.verticalSpace,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
        }));
  }
}

myStag(int cross, int main, String img, var onpress) {
  return GestureDetector(
    onTap: onpress,
    // Get.to(TodaysScreen(), arguments: img);
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        image: DecorationImage(
          image: AssetImage(img),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 10.w, bottom: 10.h),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Container(
              width: 179.w,
              height: 267.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.r),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
