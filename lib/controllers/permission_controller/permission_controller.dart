import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/vendor_flow/block_custom_dialog.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionController extends GetxController {
  Future<bool> requestPermission({
    bool oepnCamera = false,
  }) async {
    if (oepnCamera) {
      var status = await Permission.camera.status;
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        Get.defaultDialog(
            backgroundColor: Colors.transparent,
            title: "",
            content: InfoCustomDialog(
              title:
                  "This app requires access to your camera to take pictures or record videos. Please allow access in your device settings.",
              onTap: () {
                Get.close(1);
              },
            ));
        return false;
      } else {
        PermissionStatus granted = await Permission.camera.request();
        return granted.isGranted;
      }
    } else {
      var status1 = await Permission.photos.status;
      var status2 = await Permission.storage.status;
      if (status1.isGranted || status2.isGranted) {
        return true;
      } else if (status1.isPermanentlyDenied || status2.isPermanentlyDenied) {
        Get.defaultDialog(
            backgroundColor: Colors.transparent,
            title: "",
            content: InfoCustomDialog(
              title:
                  "We need access to your photo library to provide the full functionality of picture selection. You can enable access in your settings",
              onTap: () {
                Get.close(1);
              },
            ));

        return false;
      } else {
        PermissionStatus granted1 = await Permission.photos.request();
        PermissionStatus granted2 = await Permission.storage.request();

        if (granted1.isGranted == true || granted2.isGranted == true) {
          return true;
        } else {
          return false;
        }
      }
    }
  }
}
