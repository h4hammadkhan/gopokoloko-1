import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/models/vendormodels/subscription_model.dart';
import 'package:gopokoloko/services/in_app_purchase/in_app_subscription_service.dart';
import 'package:gopokoloko/utils/utils.dart';

import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionController extends GetxController {
  final InAppSubscriptionService inAppSubscriptionApi = InAppSubscriptionService();
  RxList<SubscriptionModel> packages = RxList<SubscriptionModel>();

  RxBool fetchPackagesLoader = true.obs;
  RxString fetchPackagesError = "".obs;
  RxInt caroselCurrentIndex = 0.obs;
  final UserDetailController userDetailController = Get.put(UserDetailController());

  @override
  void onInit() {
    super.onInit();
    revenueCatCustomerListener();
    revenueCatlogin();
  }

  @override
  void onClose() {
    removeRevenueCatListeners();
    super.onClose();
  }

  void setPackages(List<SubscriptionModel> fundData) {
    packages.clear();
    packages.addAll(fundData.reversed);
  }

  void fetchPackages() {
    fetchPackagesLoader.value = true;
    fetchPackagesError.value = "";

    inAppSubscriptionApi.fetchOffers().then((Map data) {
      fetchPackagesLoader.value = false;

      if (data["status"]) {
        setPackages(data["packages"]);
        fetchPackagesError.value = "";
      } else {
        fetchPackagesError.value = "Subscriptions are under review or coming soon. Please check back later.";
      }
      update();
    }).onError((error, stackTrace) {
      fetchPackagesLoader.value = false;
      fetchPackagesError.value = "Subscriptions are under review or coming soon. Please check back later.";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
      update();
    });
  }

  void purchasePackage(BuildContext context) {
    Utils.spinKitFadingCircle(context: context);
    if (!packages.any((element) => element.isPurchased == true)) {
      inAppSubscriptionApi.purchasePackage(packages[caroselCurrentIndex.value].package).then(
        (value) {
          if (value["status"]) {
            log(value["package"].toString());
            Get.close(1);
          } else {
            Get.close(1);
          }
        },
      );
    } else {
      Get.close(1);
      Get.defaultDialog(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
        title: "Subscription",
        titlePadding: EdgeInsets.only(top: 20.h),
        titleStyle: GoogleFonts.poppins(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xff03071D),
        ),
        content: Column(
          children: [
            20.w.verticalSpace,
            Text(
              'You cannot proceed with this subscription as you already have an active one. Please cancel your current subscription before continuing.',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xff03071D),
              ),
              textAlign: TextAlign.center,
            ),
            30.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.close(1);
                  },
                  child: Container(
                    height: 50.h,
                    width: 133.w,
                    decoration: BoxDecoration(
                      color: const Color(0xffA30100),
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: const Center(
                      child: Text(
                        'Okay',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }

  void revenueCatlogin() {
    String userId = userDetailController.userDetail.value.id.toString();
    inAppSubscriptionApi.login(userId).then((logInResult) {
      log(logInResult.customerInfo.toString(), name: "LOG");
    }).onError((error, stactTrace) {
      debugPrint('Login failed: $error');
    });
  }

  void revenueCatlogout() {
    inAppSubscriptionApi.logout().then((value) {
      log(value.toString(), name: "LOG");
    }).onError((error, stactTrace) {
      debugPrint('Login failed: $error');
    });
  }

  void revenueCatCustomerListener() {
    log("hit", name: "customerInfo");
    Purchases.addCustomerInfoUpdateListener((customerInfo) {
      log(customerInfo.toString(), name: "customerInfo");

      // Re-check subscription status when data changes
      if (customerInfo.activeSubscriptions.isNotEmpty) {
        // User is subscribed
        debugPrint('Active subscription: ${customerInfo.activeSubscriptions}');
      } else {
        // Subscription has ended or trial expired
        debugPrint('No active subscriptions');
      }
      // Update the notifier with the new customerInfo
    });
  }

  void removeRevenueCatListeners() {
    Purchases.removeCustomerInfoUpdateListener((customerInfo) {
      log(customerInfo.toString(), name: "removeRevenueCatListeners");
    });
  }

  Future<bool> checkSubscriptionStatus() async {
    SubscriptionStatus result = await inAppSubscriptionApi.checkSubscriptionStatus();
    if (result.status) {
      log(result.customerInfo.toString(), name: "checkSubscriptionStatus");
      return true;
    } else {
      log(result.customerInfo.toString(), name: "checkSubscriptionStatus");
      return false;
    }
  }

  Future<void> getMySubscription() async {
    SubscriptionStatus result = await inAppSubscriptionApi.checkSubscriptionStatus();
    if (result.status) {
      for (var value in result.customerInfo!.activeSubscriptions) {
        packages.asMap().entries.forEach((entry) {
          int index = entry.key; // Index of the package
          var pkg = entry.value; // Package item

          if (pkg.identifier == value) {
            packages[index].isPurchased = true;
          }
        });
      }
    } else {
      debugPrint(result.error.toString());
    }
  }
}
