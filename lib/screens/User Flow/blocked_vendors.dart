import 'package:gopokoloko/controllers/block_controller/block_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/blocked_users_model.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class BlockedVendorsScreen extends StatefulWidget {
  const BlockedVendorsScreen({
    super.key,
  });

  @override
  State<BlockedVendorsScreen> createState() => _BlockedVendorsScreenState();
}

class _BlockedVendorsScreenState extends State<BlockedVendorsScreen> {
  final BlockController blockController = Get.put(BlockController());

  @override
  void initState() {
    blockController.blockPagingController = PagingController(firstPageKey: 1);
    blockController.blockPagingController.addPageRequestListener((pageKey) {
      blockController.fetchBlockedVendors(pageKey);
    });

    blockController.searchBlockedPagingController =
        PagingController(firstPageKey: 1);
    blockController.searchBlockedPagingController
        .addPageRequestListener((pageKey) {
      blockController.searchBlockedVendorsByName(pageKey);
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
            "Blocked Vendors",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: GetBuilder<BlockController>(builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  onFieldSubmitted: (value) async {
                    blockController.updateSearchEnableValue(true);
                    blockController.searchBlockedPagingController.refresh();
                    blockController.searchBlockedVendorsByName(1);
                  },
                  controller: blockController.searchEditingController,
                  readOnly: false,
                  cursorColor: Colors.grey,
                  onChanged: (value) {},
                  keyboardType: TextInputType.emailAddress,
                  style: GoogleFonts.lato(
                      fontSize: 18.sp,
                      color: const Color(0xff747474),
                      fontWeight: FontWeight.w400),
                  decoration: InputDecoration(
                    suffixIcon: blockController.searchEnable
                        ? IconButton(
                            onPressed: () {
                              blockController.updateSearchEnableValue(false);
                              blockController.searchEditingController.clear();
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
                blockController.searchEnable
                    ? PagedListView<int, BlockedUserModel>.separated(
                        shrinkWrap: true,
                        pagingController:
                            blockController.searchBlockedPagingController,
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
                                blockController
                                    .searchBlockedPagingController.value.error
                                    .toString(),
                              ),
                            );
                          },
                          itemBuilder: (context, item, index) {
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: LoaderImage(
                                  url: item.userBlockTo?.profileImage
                                          .toString() ??
                                      ""),
                              title: Text(
                                  item.userBlockTo?.userName.toString() ?? ""),
                              subtitle: Text(
                                  formatChatTime(item.createdAt.toString())),
                              trailing: Obx(() {
                                return Button1(
                                  onTap: () {
                                    blockController.unblockVendor(
                                        item.userBlockTo!.id.toString(),
                                        index: index);
                                  },
                                  title: "Unblock",
                                  buttonwidth: 100.w,
                                  buttonHeight: 40.h,
                                  isLoading: item.loading.value,
                                );
                              }),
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
                    : PagedListView<int, BlockedUserModel>.separated(
                        shrinkWrap: true,
                        pagingController: blockController.blockPagingController,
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
                                blockController
                                    .blockPagingController.value.error
                                    .toString(),
                              ),
                            );
                          },
                          itemBuilder: (context, item, index) {
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: LoaderImage(
                                  url: item.userBlockTo?.profileImage
                                          .toString() ??
                                      ""),
                              title: Text(
                                  item.userBlockTo?.userName.toString() ?? ""),
                              subtitle: Text(
                                  formatChatTime(item.createdAt.toString())),
                              trailing: Obx(() {
                                return Button1(
                                  onTap: () {
                                    blockController.unblockVendor(
                                        item.userBlockTo!.id.toString(),
                                        index: index);
                                  },
                                  title: "Unblock",
                                  buttonwidth: 100.w,
                                  buttonHeight: 40.h,
                                  isLoading: item.loading.value,
                                );
                              }),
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
