import 'package:gopokoloko/controllers/chatcontroller/chat_controller.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/vendor_flow/chatting_screen.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/auth_textfield.dart';
import 'package:gopokoloko/widgets/custom_chat_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.isvendorflow});

  final bool isvendorflow;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final cc = Get.put(ChatController());
  final socketController = Get.put(SocketController());

  @override
  void initState() {
    cc.getChatListApi(context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Obx(
        () {
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: 391.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Obx(() {
                    return AuthTextField(
                      controller: cc.searchUserEditingController,
                      widthh: 381.w,
                      isPassword: false,
                      onChanged: (p0) {
                        cc.searchChatUser(context: context);
                      },
                      onSubmit: (p0) {
                        cc.searchChatUser(context: context);
                      },
                      prefixIcon: Image.asset(
                        "assets/images/search.png",
                        scale: 4,
                      ),
                      suffixIcon: cc.searchUser.value
                          ? GestureDetector(
                              onTap: () {
                                cc.searchUserEditingController.clear();
                                cc.searchUser.value = false;
                                FocusScope.of(context).unfocus();
                                cc.getChatListApi(context: context);
                              },
                              child: Icon(Icons.close))
                          : SizedBox.shrink(),
                      hint: 'Search',
                    );
                  }),
                ),
              ),
              20.verticalSpace,
              cc.getchatloading.value
                  ? Container(
                      height: 0.65.sh,
                      alignment: Alignment.center,
                      child: Utils.spinkitFadingCircle,
                    )
                  : cc.getchats.isEmpty
                      ? Container(
                          height: 0.65.sh,
                          alignment: Alignment.center,
                          child: const Text("No Chats Available"),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          shrinkWrap: true,
                          itemCount: cc.getchats.length,
                          itemBuilder: (context, index) {
                            final data = cc.getchats[index];
                            return GestureDetector(
                              onTap: () {
                                GlobalVaribles.conversationid =
                                    data.conversationId.toString();
                                GlobalVaribles.recieverid =
                                    data.user!.id.toString();
                                socketController.listenRecieverMessage();
                                Get.to(() => ChattingScreen(
                                      recieverid: data.user!.id.toString(),
                                    ));
                              },
                              child: CustomChatScreen(
                                data: data,
                              ),
                            );
                          },
                        ),
            ],
          );
        },
      ),
    );
  }
}
