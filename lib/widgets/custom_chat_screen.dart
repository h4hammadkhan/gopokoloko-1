import 'package:badges/badges.dart' as badges;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/chatmodels/chat_list_model.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class CustomChatScreen extends StatefulWidget {
  const CustomChatScreen({
    super.key,
    required this.data,
  });
  final ChatInboxListModel data;
  @override
  State<CustomChatScreen> createState() => _CustomChatScreen();
}

class _CustomChatScreen extends State<CustomChatScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  LoaderImage(url: data.user!.profileImage!),
                  16.w.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.user!.userName!,
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: semiBold,
                          color: themeColor,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                        width: 0.55.sw,
                        child: data.lastMessage != null
                            ? Text(
                                data.lastMessage!.message!,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: regular,
                                  color: grayColor,
                                ),
                              )
                            : const Text(""),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (data.unreadCount != 0)
                    badges.Badge(
                      badgeStyle:
                          const badges.BadgeStyle(badgeColor: themeColor),
                      badgeContent: Text(
                        data.unreadCount.toString(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: whiteColor,
                        ),
                      ),
                    ),
                  data.lastMessage != null
                      ? Text(
                          formatChatTime(data.lastMessage!.createdAt!),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: grayColor,
                          ),
                        )
                      : const Text(""),
                ],
              ),
            ],
          ),
          10.h.verticalSpace,
          Divider(
            color: grayColor.withAlpha((0.2 * 255).round()),
          ),
          10.h.verticalSpace,
        ],
      ),
    );
  }
}
