import 'package:flutter/material.dart';

class OnPress extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const OnPress({super.key, required this.onTap, required this.child});

  @override
  State<OnPress> createState() => _OnPressState();
}

class _OnPressState extends State<OnPress> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: widget.child,
    );
  }
}
