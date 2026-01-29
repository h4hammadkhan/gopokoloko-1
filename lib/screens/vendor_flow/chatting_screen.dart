// ignore_for_file: deprecated_member_use
import 'package:gopokoloko/controllers/block_controller/block_controller.dart';
import 'package:gopokoloko/controllers/chatcontroller/chat_controller.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/vendor_flow/report_user_screen.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/custom_box_chattingt_scrren.dart';
import 'package:gopokoloko/widgets/emoji_input.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class ChattingScreen extends StatefulWidget {
  final String recieverid;
  final bool formNotification;
  const ChattingScreen({
    super.key,
    required this.recieverid,
    this.formNotification = false,
  });

  @override
  State<ChattingScreen> createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  final chatController = Get.put(ChatController());
  final userController = Get.put(UserDetailController());
  final GlobalKey popupMenuKey = GlobalKey();
  final BlockController blockController = Get.put(BlockController());
  final socketController = Get.put(SocketController());

  @override
  void initState() {
    chatController.getMessegesListApi(
        context: context, recieverId: widget.recieverid);
    socketController.activeUser();
    super.initState();
  }

  void togglePopupMenu() {
    final popupMenuState = popupMenuKey.currentState as PopupMenuButtonState?;
    if (popupMenuState != null) {
      popupMenuState.showButtonMenu();
    }
  }

  @override
  void dispose() {
    socketController.inactiveUser();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (chatController.emojiShowing == true) {
          return true;
        } else {
          chatController.changeEmojiValue(true);
          return false;
        }
      },
      child: GetBuilder<ChatController>(builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: GestureDetector(
              onTap: () {
                if (widget.formNotification) {
                  Get.close(1);
                  roleRoute(userController.userDetail.value.role.toString());
                  GlobalVaribles.isHandlingNotification = false;
                } else {
                  if (chatController.emojiShowing == true) {
                    Get.back();
                    chatController.getChatListApi(context: context);
                  } else {
                    chatController.changeEmojiValue(true);
                    chatController.getChatListApi(context: context);
                  }
                }
              },
              child: const Icon(Icons.arrow_back),
            ),
            centerTitle: true,
            actions: [
              Stack(
                children: [
                  GestureDetector(
                    onTap: togglePopupMenu,
                    child: Container(
                      margin: EdgeInsets.only(right: 16.w),
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withAlpha((0.8 * 255).round()),
                      ),
                      child: Image.asset("assets/images/threedoticon.png"),
                    ),
                  ),
                  chatController.getMessegeloading
                      ? SizedBox.shrink()
                      : Positioned(
                          top: 50,
                          right: 20,
                          child: PopupMenuButton<int>(
                            menuPadding: EdgeInsets.all(10),
                            color: Colors.white,
                            key: popupMenuKey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.r),
                            ),
                            onSelected: (value) {
                              switch (value) {
                                case 1:
                                  Get.to(() => ReportUserScreen(
                                        userId: chatController
                                                .getMesseges.messageReceiver?.id
                                                .toString() ??
                                            "",
                                        // data.user.id.toString(),
                                        isvendorflow: currentRoleIsVendor(
                                            userController.userDetail.value.role
                                                .toString()),
                                      ));

                                  break;
                                case 2:
                                  chatController.getMesseges.messageReceiver
                                              ?.isBlockedByMe ==
                                          null
                                      ? blockController.blockVendor(
                                          context,
                                          chatController
                                              .getMesseges.messageReceiver!.id
                                              .toString())
                                      : blockController.unblockVendor(
                                          chatController
                                              .getMesseges.messageReceiver!.id
                                              .toString(),
                                          context: context);

                                  break;
                              }
                            },
                            itemBuilder: (context) => currentRoleIsVendor(
                                    userController.userDetail.value.role
                                        .toString())
                                ? [
                                    PopupMenuItem(
                                      height: 10,
                                      value: 1,
                                      child: const Text("Report"),
                                    ),
                                  ]
                                : [
                                    PopupMenuItem(
                                      height: 10,
                                      value: 1,
                                      child: const Text("Report"),
                                    ),
                                    PopupMenuDivider(),
                                    chatController.getMesseges.messageReceiver
                                                ?.isBlockedByMe ==
                                            null
                                        ? PopupMenuItem(
                                            height: 12,
                                            value: 2,
                                            child: const Text("Block"),
                                          )
                                        : PopupMenuItem(
                                            height: 0,
                                            value: 2,
                                            child: const Text("Unblock"),
                                          ),
                                  ],
                          ),
                        ),
                ],
              ),
            ],
          ),
          body: chatController.getMessegeloading
              ? Center(
                  child: Utils.spinkitFadingCircle,
                )
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            LoaderImage(
                                url: chatController.getMesseges.messageReceiver
                                        ?.profileImage ??
                                    ""),
                            Text(
                              chatController
                                      .getMesseges.messageReceiver?.userName ??
                                  "",
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontWeight: semiBold,
                                  color: themeColor),
                            ),
                          ],
                        ),
                      ],
                    ),
                    30.h.verticalSpace,
                    Text(
                      "Today",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: regular,
                          color: darktextColor),
                    ),
                    Expanded(
                      child:
                          chatController.getMesseges.chatListModel!.isNotEmpty
                              ? ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: chatController
                                      .getMesseges.chatListModel?.length,
                                  reverse: true,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                    vertical: 50.h,
                                  ),
                                  itemBuilder: (context, index) {
                                    final data = chatController
                                        .getMesseges.chatListModel![index];
                                    return CustomChattingScreen(
                                      isSender:
                                          userController.userDetail.value.id ==
                                              data.sender!.id,
                                      data: data,
                                    );
                                  },
                                )
                              : Text("No messeges available"),
                    ),
                    if (chatController.getMesseges.messageReceiver
                                ?.isMiBlockedByHim ==
                            null &&
                        chatController
                                .getMesseges.messageReceiver?.isBlockedByMe ==
                            null)
                      EmojiInput(
                        inputController: chatController.chatcontroller,
                        onMessageSend: () {
                          if (chatController
                              .chatcontroller.value.text.isEmpty) {
                          } else {
                            chatController.SendMessegeApi(
                                recieverid: widget.recieverid,
                                context: context,
                                socket: socketController);
                          }
                        },
                      )
                    else
                      Container(
                        color: themeColor.withAlpha((0.15 * 255).round()),
                        width: 1.sw,
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(10.w),
                        child: Column(
                          children: [
                            Text(
                              chatController.getMesseges.messageReceiver!
                                          .isMiBlockedByHim !=
                                      null
                                  ? "You are blocked by user"
                                  : chatController.getMesseges.messageReceiver!
                                              .isBlockedByMe !=
                                          null
                                      ? "You have blocked this user"
                                      : "",
                              style: TextStyle(color: themeColor),
                            ),
                          ],
                        ),
                      )
                  ],
                ),
        );
      }),
    );
  }
}
