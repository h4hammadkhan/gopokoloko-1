// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/category_list_model.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/repository/vendor_repository.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_bottom_nav_bar_screen.dart';
import 'package:image_picker/image_picker.dart';

class CreateEventController extends GetxController {
  final bottomController = Get.put(VendorBottomBar());
  final geteventcontroller = Get.put(GetVendorEventContrller());
  RxList imageFileList = [].obs;
  final lc = Get.put(LocationController());
  ImagePicker picker = ImagePicker();
  TextEditingController searchLocationEditingController =
      TextEditingController();
  Rx<TextEditingController> eventname = TextEditingController().obs;
  Rx<TextEditingController> category = TextEditingController().obs;
  Rx<TextEditingController> date = TextEditingController().obs;
  Rx<TextEditingController> time = TextEditingController().obs;
  Rx<TextEditingController> location = TextEditingController().obs;
  Rx<TextEditingController> discount = TextEditingController().obs;
  Rx<TextEditingController> totaltickets = TextEditingController().obs;
  Rx<TextEditingController> ticketprice = TextEditingController().obs;
  Rx<TextEditingController> aboutevent = TextEditingController().obs;
  Rx<TextEditingController> address = TextEditingController().obs;
  TextEditingController speakerController = TextEditingController();
  TextEditingController performerController = TextEditingController();
  TextEditingController activityController = TextEditingController();
  TextEditingController otherCategoryController = TextEditingController();
  RxList<EventData> speakerList = <EventData>[].obs;
  RxList<EventData> performerList = <EventData>[].obs;
  RxList<EventData> activityList = <EventData>[].obs;
  RxList<CategoryListModel> categories = <CategoryListModel>[].obs;
  RxList<int> selectedEventIds = <int>[].obs;
  RxList<CategoryListModel> priorityCategory = <CategoryListModel>[].obs;
  // RxList deleteImageIds = [].obs;
  // RxList deletespeaker = [].obs;
  // RxList deleteactivities = [].obs;
  // RxList deleteperformers = [].obs;
  RxBool categoryLoader = false.obs;
  RxBool searchCategoryLoader = false.obs;
  RxList<CategoryListModel> categorybyName = <CategoryListModel>[].obs;
  List<Map<String, dynamic>> categoriesfromapi = [];
  final List<String> discounttype = ['Percentage', 'Fixed'];
  RxString selectedDiscount = ''.obs;
  RxString selectedCategoryName = ''.obs; // To display the selected name
  RxInt selectedCategoryId = 0.obs;
  final formKey = GlobalKey<FormState>();
  final vendorRepository = VendorRepository();

  addSpeakers(data) {
    speakerList.add(EventData(name: data));
    update();
    speakerController.clear();
  }

  addPerformer(data) {
    if (performerList.length < 5) {
      performerList.add(EventData(name: data));
      update();
      performerController.clear();
    }
  }

  updateSelectedCategoryData(int id, String name) {
    selectedCategoryName.value = name;
    selectedCategoryId.value = id;
    otherCategoryController.text = "";
  }

  addActivity(data) {
    if (activityList.length < 5) {
      activityList.add(EventData(name: data));
      update();
      activityController.clear();
    }
  }

  void removeSpeaker(index) {
    if (speakerList[index].id != null) {
      // deletespeaker.add(speakerList[index].id);
      speakerList.removeAt(index);
    } else {
      speakerList.removeAt(index);
    }
    update();
  }

  void removePerformer(index) {
    if (performerList[index].id != null) {
      // deleteperformers.add(performerList[index].id);

      performerList.removeAt(index);
    } else {
      performerList.removeAt(index);
    }
    update();
  }

  void removeActivity(index) {
    if (activityList[index].id != null) {
      // deleteactivities.add(activityList[index].id);
      activityList.removeAt(index);
    } else {
      activityList.removeAt(index);
    }
    update();
  }

  formateDiscountValue() {
    String value = discount.value.text.trim();

    if (selectedDiscount.value == "Fixed" && !value.startsWith("\$")) {
      discount.value.text = "\$$value";
    } else if (selectedDiscount.value == "Percentage" && !value.endsWith("%")) {
      discount.value.text = "$value%";
    }
  }

  void resetFields() {
    speakerList = <EventData>[].obs;
    performerList = <EventData>[].obs;
    activityList = <EventData>[].obs;
    otherCategoryController.text = "";
    category.value.text = "";
    categorybyName.clear();
    selectedCategoryId.value = 0;
    selectedCategoryName.value = '';
    eventname.value.text = "";
    date.value.text = "";
    time.value.text = "";
    address.value.text = "";
    lc.address.value.text = "";
    aboutevent.value.text = "";
    speakerController.text = "";
    performerController.text = "";
    activityController.text = "";
    totaltickets.value.text = "";
    ticketprice.value.text = "";
    selectedDiscount.value = '';
    discount.value.text = '';
    imageFileList.clear();
  }

  void pickImages({required ImageSource source}) async {
    if (source == ImageSource.gallery) {
      final List<XFile> selectedImages = await picker.pickMultiImage();

      if (selectedImages.isNotEmpty) {
        final List<XFile> validImages = selectedImages.where((file) {
          final extension = file.name.split('.').last.toLowerCase();
          return ['jpg', 'jpeg', 'png', 'gif', 'bmp'].contains(extension);
        }).toList();

        if (validImages.isNotEmpty) {
          for (var image in validImages) {
            imageFileList.add(Media(
              path: image.path,
            ));
          }
        }
      }
    } else if (source == ImageSource.camera) {
      final XFile? cameraImage =
          await picker.pickImage(source: ImageSource.camera);
      if (cameraImage != null) {
        final extension = cameraImage.name.split('.').last.toLowerCase();
        if (['jpg', 'jpeg', 'png', 'gif', 'bmp'].contains(extension)) {
          imageFileList.add(Media(
            path: cameraImage.path,
          ));
        }
      }
    }
    update();
  }

  clearControllers() {
    imageFileList.clear();
    eventname.value.clear();
    date.value.clear();
    time.value.clear();
    lc.address.value.clear();
    lc.longitude.value.toString();
    lc.latitude.value.toString();
    discount.value.clear();
    totaltickets.value.clear();
    ticketprice.value.clear();
    aboutevent.value.clear();
    selectedCategoryName.value = "";
    speakerList.clear();
    performerList.clear();
    activityList.clear();
  }

  removeImage(int index) {
    if (imageFileList[index].id != null) {
      // deleteImageIds.add(imageFileList[index].id);
    }
    imageFileList.removeAt(index);
    update();
  }

  createEvent({required BuildContext context}) async {
    if (formKey.currentState!.validate()) {
      final body = {
        'name': eventname.value.text,
        'category': otherCategoryController.text.isNotEmpty
            ? otherCategoryController.text
            : selectedCategoryId.value.toString(),
        'date': date.value.text,
        'time': time.value.text,
        'location': lc.address.value.text,
        'longitude': lc.longitude.value.toString(),
        'latitude': lc.latitude.value.toString(),
        'discount': discount.value.text,
        'total_tickets': totaltickets.value.text,
        'ticket_price':
            ticketprice.value.text.substring(1, ticketprice.value.text.length),
        'about': aboutevent.value.text,
        'discount_type': selectedDiscount.value,
      };

      for (var i = 0; i < speakerList.length; i++) {
        body['speakers[$i]'] = speakerList[i].name.toString();
      }

      for (var i = 0; i < performerList.length; i++) {
        body['performers[$i]'] = performerList[i].name.toString();
      }

      for (var i = 0; i < activityList.length; i++) {
        body['activities[$i]'] = activityList[i].name.toString();
      }

      if (imageFileList.isEmpty) {
        Get.snackbar(
          'Note',
          'Please select atleast 1 image',
          backgroundColor: Colors.white,
        );
      } else {
        final res = await vendorRepository.createEventApi(
            context: context, body: body, multiplefile: imageFileList);
        if (res["status"]) {
          bottomController.itemSelect(2);
          clearControllers();
        } else {
          log("error", name: res["message"][0].toString());
        }
      }
    }
  }

  editEventApi({required BuildContext context, required var eventid}) async {
    final getVendorEventController = Get.put(GetVendorEventContrller());
    if (formKey.currentState!.validate()) {
      final body = {
        'eventid': eventid.toString(),
        'name': eventname.value.text,
        'category': otherCategoryController.text.isNotEmpty
            ? otherCategoryController.text
            : selectedCategoryId.value.toString(),
        'date': date.value.text,
        'time': time.value.text,
        'location': lc.address.value.text,
        'longitude': lc.longitude.value.toString(),
        'latitude': lc.latitude.value.toString(),
        'discount': discount.value.text,
        'total_tickets': totaltickets.value.text,
        'ticket_price':
            ticketprice.value.text.substring(1, ticketprice.value.text.length),
        'about': aboutevent.value.text,
        'discount_type': selectedDiscount.value,
      };

      for (var i = 0; i < speakerList.length; i++) {
        body['speakers[$i]'] = speakerList[i].name.toString();
      }

      for (var i = 0; i < performerList.length; i++) {
        body['performers[$i]'] = performerList[i].name.toString();
      }

      for (var i = 0; i < activityList.length; i++) {
        body['activities[$i]'] = activityList[i].name.toString();
      }

      // for (int i = 0; i < deleteImageIds.length; i++) {
      //   body['deletedMedia[$i]'] = deleteImageIds[i].toString();
      // }

      // for (int i = 0; i < deletespeaker.length; i++) {
      //   body['deletedSpeakers[$i]'] = deletespeaker[i].toString();
      // }

      // for (int i = 0; i < deleteactivities.length; i++) {
      //   body['deletedActivities[$i]'] = deleteactivities[i].toString();
      // }

      // for (int i = 0; i < deleteperformers.length; i++) {
      //   body['deletedPerformers[$i]'] = deleteperformers[i].toString();
      // }
      var multipartFile = imageFileList.where((element) => element.id == null);
      final res = await vendorRepository.editEventApi(
          context: context, body: body, multiplefile: multipartFile);
      if (res != null && res['data'] != null) {
        getVendorEventController.getEventOwnListApi(context: context);
        Get.close(2);
        clearControllers();
      } else {
        log("error", name: "failed to update event");
      }
    }
  }

  addEditEventData({required dynamic data}) {
    resetFields();
    clearControllers();
    eventname.value.text = data.name!;
    selectedDiscount.value = data.discounttype!;
    date.value.text = data.date!;
    time.value.text = data.time!;
    lc.address.value.text = data.location!;
    discount.value.text = data.discount!;
    totaltickets.value.text = data.totalTickets!;
    ticketprice.value.text = '\$${data.ticketPrice ?? '0'}';
    aboutevent.value.text = data.about!;
    selectedCategoryId.value = data.eventCategory?.id!;
    selectedCategoryName.value = data.eventCategory?.eventCategory;
    category.value.text = data.eventCategory?.eventCategory;
    otherCategoryController.text = data?.eventCategory?.customCategory ?? "";
    speakerList.clear();
    for (var element in data.eventSpeakers!) {
      speakerList.add(EventData(name: element.name, id: element.id));
    }
    performerList.clear();
    for (var element in data.eventPerformers!) {
      performerList.add(EventData(name: element.name, id: element.id));
    }
    activityList.clear();
    for (var element in data.eventActivities!) {
      activityList.add(EventData(name: element.name, id: element.id));
    }
    imageFileList.clear();
    for (var imagepath in data.media!) {
      imageFileList.add(imagepath);
    }
  }

  // getCreateCategoryApi({required BuildContext context}) async {
  //   categoryLoader.value = true;
  //   final res = await vendorRepository.getCreateCategoryEventApi(context: context);
  //   if (res != null && res['data'] != null) {
  //     categoryLoader.value = false;
  //     List<String> newcategory = [];

  //     for (int i = 0; i < res["data"]["results"].length; i++) {
  //       newcategory.add(res["data"]["results"][i]["event_category"]);
  //     }
  //     categoriesfromapi = newcategory;
  //   } else {
  //     categoryLoader.value = false;
  //   }
  // }

  Future searchCategoryByCharacter(BuildContext context) async {
    searchCategoryLoader.value = true;
    Map data = {"category_name": category.value.text};
    final res = await vendorRepository.getEventCategoriesByNameApi(
        context: context, body: data);

    if (res != null && res['data'] != null) {
      if (res['data'].length > 0) {
        categorybyName.clear();
        searchCategoryLoader.value = false;
        categorybyName.value = (res['data'] as List)
            .map((item) => CategoryListModel.fromJson(item))
            .toList();
        categorybyName.add(CategoryListModel(eventCategory: "Other"));
      } else {
        searchCategoryLoader.value = false;
        categorybyName.clear();
        categorybyName.add(CategoryListModel(eventCategory: "Other"));
      }
    } else {
      searchCategoryLoader.value = false;
    }
  }

  Future<void> getCreateCategoryApi() async {
    categoryLoader.value = true;
    vendorRepository.getCreateCategoryEventApi().then((res) {
      if (res != null && res['data'] != null) {
        categoryLoader.value = false;

        categories.value = (res['data']['results'] as List)
            .map((item) => CategoryListModel.fromJson(item))
            .toList();
        categoriesfromapi = categories
            .map((category) => {
                  'id': category.id,
                  'name': category.eventCategory,
                })
            .toList();
        priorityCategory.value =
            categories.where((item) => item.priority != null).toList();
        priorityCategory.insert(
            0,
            CategoryListModel(
                createdAt: '',
                eventCategory: 'All',
                eventCategoryImage: 'assets/images/Group 11403.png'));
        priorityCategory.insert(
            priorityCategory.length,
            CategoryListModel(
                createdAt: '',
                eventCategory: 'Other',
                eventCategoryImage: 'assets/images/Group 4520.png'));
      } else {
        categoryLoader.value = false;
      }
    }).onError((error, stackTrace) {
      categoryLoader.value = false;
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }
}
