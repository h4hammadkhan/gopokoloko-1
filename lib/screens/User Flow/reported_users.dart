import 'package:gopokoloko/controllers/report_controller/report_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/reported_users_model.dart';
import 'package:gopokoloko/screens/User%20Flow/reported_events_reason.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ReportedUsersScreen extends StatefulWidget {
  const ReportedUsersScreen({
    super.key,
  });

  @override
  State<ReportedUsersScreen> createState() => _ReportedUsersScreenState();
}

class _ReportedUsersScreenState extends State<ReportedUsersScreen> {
  final ReportController reportController = Get.put(ReportController());

  @override
  void initState() {
    reportController.repotredUserPagingController =
        PagingController(firstPageKey: 1);
    reportController.repotredUserPagingController
        .addPageRequestListener((pageKey) {
      reportController.fetchRepotedUsers(pageKey);
    });

    reportController.searchRepotredUserPagingController =
        PagingController(firstPageKey: 1);
    reportController.searchRepotredUserPagingController
        .addPageRequestListener((pageKey) {
      reportController.searchRepotedUsersOrVendorsByName(pageKey);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: const Icon(Icons.arrow_back)),
          centerTitle: true,
          title: Text(
            "Reported Users",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: GetBuilder<ReportController>(builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: controller.searchEditingController,
                  onFieldSubmitted: (value) async {
                    controller.updateSearchEnableValue(true);
                    controller.searchRepotredUserPagingController.refresh();
                    controller.searchRepotedUsersOrVendorsByName(1);
                  },
                  readOnly: false,
                  cursorColor: Colors.grey,
                  onChanged: (value) {},
                  keyboardType: TextInputType.emailAddress,
                  style: GoogleFonts.lato(
                      fontSize: 18.sp,
                      color: const Color(0xff747474),
                      fontWeight: FontWeight.w400),
                  decoration: InputDecoration(
                    suffixIcon: controller.searchEnable
                        ? IconButton(
                            onPressed: () {
                              controller.updateSearchEnableValue(false);
                              controller.searchEditingController.clear();
                              FocusScope.of(context).unfocus();
                            },
                            icon: Icon(Icons.close))
                        : null,
                    filled: true,
                    fillColor: const Color.fromRGBO(255, 255, 255, 1),
                    hintText: "Search...",
                    prefixIcon: Icon(
                      Icons.search_sharp,
                      color: mgrey.withAlpha((0.5 * 255).round()),
                      size: 20,
                    ),
                    hintStyle: const TextStyle(
                        color: Color(0xff97A7C3), fontWeight: light),
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 10.h, horizontal: 20.0.w),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff97A7C3)),
                      borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff97A7C3)),
                      borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff97A7C3)),
                      borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff97A7C3)),
                      borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                    ),
                  ),
                ),
                controller.searchEnable
                    ? PagedListView<int, ReportedUsersModel>.separated(
                        shrinkWrap: true,
                        pagingController:
                            controller.searchRepotredUserPagingController,
                        builderDelegate: PagedChildBuilderDelegate(
                          firstPageProgressIndicatorBuilder: (context) {
                            return SizedBox(
                              height: 0.8.sh,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: themeColor,
                                ),
                              ),
                            );
                          },
                          newPageProgressIndicatorBuilder: (context) {
                            return CircularProgressIndicator(
                              color: themeColor,
                            );
                          },
                          firstPageErrorIndicatorBuilder: (context) {
                            return Center(
                              child: Text(
                                controller
                                    .searchRepotredUserPagingController.error
                                    .toString(),
                              ),
                            );
                          },
                          itemBuilder: (context, item, index) {
                            return ListTile(
                              onTap: () {
                                Get.to(() => ReportedEventsReasonScreen(
                                      description: item.description.toString(),
                                      reason: item.reason.toString(),
                                      title: "Vendor",
                                    ));
                              },
                              contentPadding: EdgeInsets.zero,
                              leading: LoaderImage(
                                  url: item.reportedUser?.profileImage
                                          .toString() ??
                                      ""),
                              title: Text(
                                  item.reportedUser?.userName.toString() ?? ""),
                              subtitle: Text(
                                  formatChatTime(item.createdAt.toString())),
                            );
                          },
                        ),
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          );
                        },
                      )
                    : PagedListView<int, ReportedUsersModel>.separated(
                        shrinkWrap: true,
                        pagingController:
                            controller.repotredUserPagingController,
                        builderDelegate: PagedChildBuilderDelegate(
                          noItemsFoundIndicatorBuilder: (context) {
                            return Center(
                              child: Text("No Data Found"),
                            );
                          },
                          firstPageProgressIndicatorBuilder: (context) {
                            return SizedBox(
                              height: 0.8.sh,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: themeColor,
                                ),
                              ),
                            );
                          },
                          newPageProgressIndicatorBuilder: (context) {
                            return CircularProgressIndicator(
                              color: themeColor,
                            );
                          },
                          firstPageErrorIndicatorBuilder: (context) {
                            return Center(
                              child: Text(
                                controller.repotredUserPagingController.error
                                    .toString(),
                              ),
                            );
                          },
                          itemBuilder: (context, item, index) {
                            return ListTile(
                              onTap: () {
                                Get.to(() => ReportedEventsReasonScreen(
                                      description: item.description.toString(),
                                      reason: item.reason.toString(),
                                      title: "Vendor",
                                    ));
                              },
                              contentPadding: EdgeInsets.zero,
                              leading: LoaderImage(
                                  url: item.reportedUser?.profileImage
                                          .toString() ??
                                      ""),
                              title: Text(
                                  item.reportedUser?.userName.toString() ?? ""),
                              subtitle: Text(
                                  formatChatTime(item.createdAt.toString())),
                            );
                          },
                        ),
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          );
                        },
                      ),
              ],
            );
          }),
        ));
  }
}
