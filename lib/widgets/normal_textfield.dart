import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';

class NormalTextField extends StatefulWidget {
  final String text;
  final int? maxLength;
  final Icon? icon;
  final TextEditingController? inputController;
  final Widget? suffixicon;
  final int? maxLines;
  final String? Function(String?)? validator;
  final String? Function(String?)? onFieldSubmitted;
  final Function()? onEditingComplete;
  final FocusNode? focusNode;
  final Function(PointerDownEvent)? onTapOutside;
  final bool istrue;
  final Function(String)? onChange;
  final TextInputType keyboardtype;
  final List<TextInputFormatter>? inputFormatters;

  const NormalTextField({
    this.istrue = false,
    this.focusNode,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.onTapOutside,
    this.validator,
    required this.text,
    this.icon,
    this.inputController,
    this.onChange,
    this.suffixicon,
    this.maxLength = 100,
    this.maxLines = 1,
    this.keyboardtype = TextInputType.emailAddress,
    this.inputFormatters,
    super.key,
  });

  @override
  State<NormalTextField> createState() => _NormalTextFieldState();
}

class _NormalTextFieldState extends State<NormalTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        readOnly: widget.istrue,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        focusNode: widget.focusNode,
        onFieldSubmitted: widget.onFieldSubmitted,
        validator: widget.validator,
        maxLines: widget.maxLines,
        inputFormatters: widget.inputFormatters,
        cursorColor: mgrey,
        controller: widget.inputController,
        maxLength: widget.maxLength,
        keyboardType: widget.keyboardtype,
        onChanged: widget.onChange,
        onTapOutside: widget.onTapOutside,
        onEditingComplete: widget.onEditingComplete,
        style: TextStyle(
            fontSize: 18.sp,
            color: const Color(0xff747474),
            fontWeight: FontWeight.w400),
        decoration: InputDecoration(
          errorMaxLines: 2,
          suffixIcon: widget.suffixicon,
          filled: true,
          fillColor: Colors.white,
          prefixIcon: widget.icon,
          hintText: widget.text,
          hintStyle: TextStyle(
              color: const Color(0xff667080).withAlpha((0.9 * 255).round()),
              fontFamily: 'Poppins',
              fontSize: 14.sp),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: themeColor, width: 1.5),
            borderRadius: BorderRadius.all(
                Radius.circular(widget.maxLines! > 1 ? 20.r : 100.0.r)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: mgrey, width: 1.5),
            borderRadius: BorderRadius.all(
                Radius.circular(widget.maxLines! > 1 ? 20.r : 100.0.r)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: themeColor, width: 1.5),
            borderRadius: BorderRadius.all(
                Radius.circular(widget.maxLines! > 1 ? 20.r : 100.0.r)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
            borderRadius: BorderRadius.all(
                Radius.circular(widget.maxLines! > 1 ? 20.r : 100.0.r)),
          ),
          counterText: '',
        ),
      ),
    );
  }
}
