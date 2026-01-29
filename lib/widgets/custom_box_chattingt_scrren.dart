import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class CustomChattingScreen extends StatefulWidget {
  const CustomChattingScreen({super.key, required this.isSender, this.data});
  final bool isSender;
  final dynamic data;

  @override
  State<CustomChattingScreen> createState() => _CustomChattingScreen();
}

class _CustomChattingScreen extends State<CustomChattingScreen> {
  final uc = Get.put(UserDetailController());

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final isSender = widget.isSender;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment:
            !isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!isSender)
                Padding(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: LoaderImage(url: data.sender.profileImage),
                ),
              if (!isSender) const SizedBox(width: 10),
              Column(
                crossAxisAlignment: isSender
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.end,
                children: [
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: 0.75.sw,
                      minWidth: 60.w,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSender
                          ? themeColor
                          : themeColor.withAlpha((0.15 * 255).round()),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(isSender ? 20 : 0),
                        bottomRight: Radius.circular(isSender ? 0 : 20),
                      ),
                    ),
                    child: Text(
                      data.message,
                      style: TextStyle(
                        color: isSender ? Colors.white : Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  10.verticalSpace,
                  Text(
                    formatChatTime(data.createdAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: isSender ? Colors.black54 : themeColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
