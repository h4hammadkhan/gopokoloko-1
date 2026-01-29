// ignore_for_file: deprecated_member_use
import 'dart:io';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:gopokoloko/controllers/chatcontroller/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/helper.dart';

class EmojiInput extends StatefulWidget {
  const EmojiInput({
    super.key,
    required this.inputController,
    required this.onMessageSend,
  });

  final TextEditingController inputController;
  final VoidCallback onMessageSend;

  @override
  State<EmojiInput> createState() => _EmojiInputState();
}

class _EmojiInputState extends State<EmojiInput> with WidgetsBindingObserver {
  final cc = Get.put(ChatController());
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        cc.changeEmojiValue(true);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    focusNode.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    final isKeyboardVisible = bottomInset > 0.0;
    if (isKeyboardVisible) {
      cc.changeEmojiValue(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      builder: (cc) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                            color: mblue.withAlpha((0.5 * 255).round())),
                        boxShadow: [
                          BoxShadow(
                              offset: const Offset(0, 1),
                              blurRadius: 5,
                              color: Colors.grey.withAlpha((0.2 * 255).round()))
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                              child: TextFormField(
                            controller: cc.chatcontroller,
                            maxLines: 3,
                            minLines: 1,
                            decoration: InputDecoration(
                              hintText: "Type here...",
                              hintStyle: TextStyle(
                                  color:
                                      grayColor.withAlpha((0.5 * 255).round()),
                                  fontSize: 14.sp,
                                  fontWeight: regular),
                              border: InputBorder.none,
                            ),
                          )),
                          GestureDetector(
                            onTap: () {
                              if (cc.emojiShowing == false) {
                                cc.changeEmojiValue(true);
                              } else {
                                keyboardDismissle(context);
                                Future.delayed(
                                    const Duration(milliseconds: 300), () {
                                  cc.changeEmojiValue(false);
                                });
                              }
                            },
                            child: SvgPicture.asset(
                              "assets/images/Icon feather-smile.svg",
                            ),
                          ),
                          10.w.horizontalSpace,
                          GestureDetector(
                            onTap: widget.onMessageSend,
                            child: cc.sendMessegeloading
                                ? SizedBox(
                                    width: 20.w,
                                    height: 25.h,
                                    child: const CircularProgressIndicator(
                                      color: themeColor,
                                    ),
                                  )
                                : Container(
                                    width: 40.w,
                                    height: 40.h,
                                    decoration: BoxDecoration(
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                              offset: const Offset(2, 4),
                                              color:
                                                  grayColor.withOpacity(0.20),
                                              blurRadius: 8)
                                        ],
                                        color: whiteColor,
                                        shape: BoxShape.circle),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        "assets/images/Group 11617.svg",
                                        fit: BoxFit.scaleDown,
                                      ),
                                    ),
                                  ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Offstage(
              offstage: cc.emojiShowing,
              child: EmojiPicker(
                textEditingController: widget.inputController,
                config: Config(
                  height: 256,
                  checkPlatformCompatibility: true,
                  emojiViewConfig: EmojiViewConfig(
                    backgroundColor: const Color(0xFF22272B),
                    emojiSizeMax: 28 * (Platform.isIOS ? 1.2 : 1.0),
                  ),

                  // swapCategoryAndBottomBar: false,
                  skinToneConfig: const SkinToneConfig(),
                  categoryViewConfig: const CategoryViewConfig(),
                  bottomActionBarConfig: const BottomActionBarConfig(
                    showBackspaceButton: false,
                    showSearchViewButton: false,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
