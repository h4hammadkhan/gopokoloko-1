// ignore_for_file: camel_case_extensions, prefer_typing_uninitialized_variables, unrelated_type_equality_checks
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/colors.dart';

extension extString on String {
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  bool get isValidName {
    final nameRegExp =
        RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isNotNull {
    return this != 0;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

// ignore: must_be_immutable
class AuthTextField extends StatefulWidget {
  final submit;
  final widthh;
  double? labelfont;
  final controller;
  final suffixIcon;
  final validator;
  final isPassword;
  // final labelText;
  final prefixIcon;
  final hint;
  double? fontsiz;
  final colors;
  var icon;
  final heightt;
  final maxlines;
  final fborder;
  final eborder;
  final keyboard;
  final String label;
  final Color bordercolor;
  final maxlength;
  final bool biglengthtextfield;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmit;
  AuthTextField(
      {super.key,
      this.labelfont,
      this.submit,
      this.colors,
      this.fontsiz,
      this.controller,
      this.hint,
      this.validator,
      this.icon,
      this.suffixIcon,
      required this.widthh,
      required this.isPassword,
      this.prefixIcon,
      this.heightt,
      this.maxlines,
      this.fborder,
      this.eborder,
      this.keyboard,
      this.label = "",
      this.maxlength,
      this.bordercolor = const Color(0xff667080),
      this.biglengthtextfield = false,
      this.onChanged,
      this.onSubmit});

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool isObes = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != "")
          Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 3),
            child: Text(
              widget.label,
              style: GoogleFonts.poppins(
                  color: const Color(0xff667080),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600),
            ),
          ),
        SizedBox(
            width: widget.widthh,
            height: widget.heightt,
            child: TextFormField(
              controller: widget.controller,
              onFieldSubmitted: widget.onSubmit,
              maxLength: widget.maxlength,
              maxLines: widget.maxlines,
              obscureText: widget.isPassword == true ? isObes : false,
              cursorColor: kFieldHintColor,
              keyboardType: widget.keyboard,
              style: TextStyle(
                  fontSize: 18.sp,
                  color: const Color(0xff747474),
                  fontWeight: FontWeight.w400),
              decoration: InputDecoration(
                // prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.white,
                prefixIcon: widget.prefixIcon,
                hintText: widget.hint,
                suffixIcon: widget.isPassword == true
                    ? GestureDetector(
                        onTap: () {
                          setState(() {
                            isObes = !isObes;
                          });
                        },
                        child: Icon(
                          isObes == false
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: kFieldHintColor,
                        ),
                      )
                    : widget.suffixIcon,
                hintStyle: TextStyle(
                    color: Colors.grey.withAlpha((0.75 * 255).round()),
                    fontFamily: 'Poppins',
                    fontSize: 14.sp),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: themeColor, width: 1.5),
                  borderRadius: BorderRadius.all(
                    Radius.circular(widget.biglengthtextfield ? 20.r : 100.0.r),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: kFieldHintColor, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(
                      widget.biglengthtextfield ? 20.r : 100.0.r)),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: themeColor, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: widget.bordercolor, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(
                      widget.biglengthtextfield ? 20.r : 100.0.r)),
                ),
              ),
              onChanged: widget.onChanged,
            )),
      ],
    );
  }
}
