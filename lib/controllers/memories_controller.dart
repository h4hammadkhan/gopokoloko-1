// ignore_for_file: prefer_typing_uninitialized_variables, use_build_context_synchronously
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/User%20Flow/user_bottomnavber.dart';
import 'package:gopokoloko/models/userFlowModels/memories_model.dart';
import 'package:gopokoloko/repository/user_repository.dart';
import 'package:image_picker/image_picker.dart';

class MemoriesController extends GetxController {
  var imageFile;
  var selectedItem;
  var imagePath;
  RxBool issave = false.obs;
  RxBool memorieslistloader = false.obs;
  RxBool deletelistloader = false.obs;
  RxList<MemoriesListModel> memoriesList = <MemoriesListModel>[].obs;

  final user = UserRepository();
  final List<String> images = [
    'assets/images/memories.png',
    'assets/images/memories1.png',
    'assets/images/memories2.png',
    'assets/images/memories3.png',
    'assets/images/memories2.png',
    'assets/images/memories3.png',
  ];

  onSelectItem({required String url}) {
    selectedItem = url;
    update();
  }

  saveMemoriesData({required List<MemoriesListModel> data}) {
    memoriesList.clear();
    memoriesList.value = data;
  }

  void showMediaSelectionDialog(context, {required bool isFrom}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Select Media",
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Select Image"),
                onTap: () {
                  Navigator.of(context).pop();
                  getPicture(isFrom: isFrom);
                },
              ),
              ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text("Click Video or picture"),
                onTap: () {
                  Navigator.of(context).pop();
                  getPicture(isVideo: true, isFrom: isFrom);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  getPicture({bool isVideo = false, required bool isFrom}) async {
    XFile? pickedFile;
    if (isVideo) {
      pickedFile = await ImagePicker().pickVideo(source: ImageSource.camera);
    } else {
      pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
    }
    if (pickedFile != null) {
      imageFile = File(pickedFile.path);
      images.add(pickedFile.path);
      update();
      if (isFrom) {
        Get.close(1);
      }
      // Get.to(() => const CreateMemories());
    }
  }

  createMemoryApi({required BuildContext context, required File url}) async {
    final bottomController = Get.put(SocialBottomBar());

    issave.value = true;
    final res = await user.createMemories(context: context, file: url);
    if (res != null) {
      issave.value = false;
      bottomController.itemSelect(2);
      Get.close(1);
      await getMemoriesListApi(context: context);
    } else {
      issave.value = false;
    }
    update();
  }

  getMemoriesListApi({required BuildContext context}) async {
    memorieslistloader.value = true;
    final res = await user.getMemoriesList(context: context);

    if (res != null) {
      memorieslistloader.value = false;
      saveMemoriesData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => MemoriesListModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      memorieslistloader.value = false;
    }
    update();
  }

  deleteMemoriesListApi(
      {required BuildContext context, required int id}) async {
    final bottomController = Get.put(SocialBottomBar());

    deletelistloader.value = true;
    final res = await user.deleteMemoriesList(context: context, id: id);

    if (res != null) {
      deletelistloader.value = false;
      bottomController.itemSelect(2);
      Get.close(1);

      await getMemoriesListApi(context: context);
    } else {
      deletelistloader.value = false;
    }
    update();
  }
}
