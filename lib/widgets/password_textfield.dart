import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';

class PasswordTextField extends StatefulWidget {
  final String text;
  final String? Function(String?)? validator;
  final TextEditingController? inputController;
  final String? Function(String?)? onFieldSubmitted;
  final FocusNode? focusNode;

  const PasswordTextField({
    this.focusNode,
    this.validator,
    this.onFieldSubmitted,
    required this.text,
    this.inputController,
    super.key,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool pwdVisibility = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          child: TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            focusNode: widget.focusNode,
            onFieldSubmitted: widget.onFieldSubmitted,
            validator: widget.validator,
            controller: widget.inputController,
            obscureText: !pwdVisibility,
            onChanged: (value) {},
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(
                fontSize: 18.sp,
                color: const Color(0xff747474),
                fontWeight: FontWeight.w400),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: widget.text,
              hintStyle: TextStyle(
                  color: Colors.grey.withAlpha((0.75 * 255).round()),
                  fontFamily: 'Poppins',
                  fontSize: 14.sp),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: themeColor, width: 1.5),
                borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: mgrey, width: 1.5),
                borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: themeColor, width: 1.5),
                borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
              ),
              suffixIcon: InkWell(
                onTap: () => setState(
                  () => pwdVisibility = !pwdVisibility,
                ),
                child: Icon(
                  pwdVisibility
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.grey.shade400,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
