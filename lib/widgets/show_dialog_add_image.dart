import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';

void showImagePickerDialog({
  required BuildContext context,
  required VoidCallback onCameraPressed,
  required VoidCallback onGalleryPressed,
}) {
  showDialog(
    barrierColor: const Color(0xff667080).withAlpha((0.8 * 255).round()),
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          width: 114,
          height: 243,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 1.sw,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 60),
                      child: Text(
                        'Upload Image',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: themeColor, // Adjust text color
                        ),
                      ),
                    ),
                    20.horizontalSpace,
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.grey,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
              20.verticalSpace,
              Container(
                height: 50,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 5.0),
                child: ElevatedButton(
                  onPressed: onCameraPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Camera',
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
              ),
              Container(
                height: 50,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                child: OutlinedButton(
                  onPressed: onGalleryPressed,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xff19246A), width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Gallery',
                    style: TextStyle(fontSize: 14, color: Color(0xff03071D)),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
