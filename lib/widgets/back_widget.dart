import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetBack extends StatefulWidget {
  final Widget child;
  const GetBack({super.key, required this.child});

  @override
  State<GetBack> createState() => _GetBackState();
}

class _GetBackState extends State<GetBack> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: widget.child,
    );
  }
}
