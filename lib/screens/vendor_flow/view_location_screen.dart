// ignore_for_file: deprecated_member_use, invalid_use_of_protected_member

import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:gopokoloko/controllers/authControllers/create_profile_controller.dart';
import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';

class ViewLocationScreen extends StatefulWidget {
  const ViewLocationScreen({
    super.key,
    this.isFromDetailPage = false,
    this.lat,
    this.lng,
  });

  final bool? isFromDetailPage;
  final double? lat;
  final double? lng;

  @override
  State<ViewLocationScreen> createState() => _ViewLocationScreenState();
}

class _ViewLocationScreenState extends State<ViewLocationScreen> {
  final cp = Get.put(CreateProfileController());
  final searchcontroller = Get.put(UserSearchController());
  final createEventController = Get.put(CreateEventController());

  @override
  void initState() {
    super.initState();
    if (widget.isFromDetailPage == false &&
        widget.lat != null &&
        widget.lng != null) {
      cp.lc.getCurrentLocation(lat: widget.lat!, lng: widget.lng!);
    } else {
      cp.lc.getCurrentLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        title: Text(
          textAlign: TextAlign.center,
          'View Location',
          style:
              TextStyle(fontSize: 22.sp, color: blackColor, fontWeight: bold),
        ),
      ),
      body: Stack(
        children: [
          SizedBox(
            height: Get.height,
            width: Get.width,
            child: Obx(
              () => GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: cp.lc.currentLocation.value,
                  zoom: 14.0,
                ),
                markers: cp.lc.markers.value,
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
                mapType: MapType.normal,
                onTap: (LatLng tappedPoint) {
                  cp.lc.moveCameraToCurrentLocation(tappedPoint);
                },
                onMapCreated: (GoogleMapController controller) {
                  cp.lc.setGoogleMapController(controller);
                },
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 24.w, top: 115.h),
            child: Row(
              children: [
                SizedBox(
                  width: 306.w,
                  child: placesAutoCompleteTextField(),
                ),
                15.w.horizontalSpace,
                GestureDetector(
                  onTap: () {
                    cp.lc.getCurrentLocation();
                  },
                  child: Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.white),
                    child: const Icon(
                      Icons.gps_fixed,
                      color: themeColor,
                    ),
                  ),
                )
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              if (widget.isFromDetailPage == false) {
                Get.close(1);
                var res = await cp.lc.getAddressFromLatLong(
                  lat: double.parse(cp.lc.latitude.toString()),
                  long: double.parse(cp.lc.longitude.toString()),
                );
                searchcontroller.location.value.text = res;
                searchcontroller.latitude.value =
                    double.parse(cp.lc.latitude.toString());
                searchcontroller.longitude.value =
                    double.parse(cp.lc.longitude.toString());
              } else if (widget.lat != null && widget.lng != null) {
                cp.lc.getCurrentLocation(lat: widget.lat!, lng: widget.lng!);
              }
              createEventController.searchLocationEditingController.clear();
            },
            child: Container(
              margin: EdgeInsets.only(top: 850.h, left: 68.w),
              height: 50.h,
              width: 295.w,
              child: Button1(
                  title: widget.isFromDetailPage!
                      ? "Get Direction"
                      : "Set Location"),
            ),
          ),
        ],
      ),
    );
  }

  placesAutoCompleteTextField() {
    return SizedBox(
      height: 50,
      child: GooglePlaceAutoCompleteTextField(
        boxDecoration: BoxDecoration(
          border: Border.all(color: mgrey),
          borderRadius: BorderRadius.all(
            Radius.circular(100.0.r),
          ),
          color: whiteColor,
        ),
        focusNode: FocusNode(),
        textEditingController:
            createEventController.searchLocationEditingController,
        googleAPIKey: cp.lc.googlePlace,
        inputDecoration: InputDecoration(
          errorMaxLines: 2,
          filled: true,
          fillColor: Colors.white,
          hintText: "Enter your Location ",
          hintStyle: TextStyle(
              color: const Color(0xff667080).withAlpha((0.9 * 255).round()),
              fontFamily: 'Poppins',
              fontSize: 14.sp),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent, width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
          ),
          counterText: '',
        ),
        debounceTime: 400,
        // countries: ["in", "fr"],
        isLatLngRequired: true,
        getPlaceDetailWithLatLng: (Prediction prediction) {
          if (kDebugMode) {
            print("placeDetails${prediction.lat}");
          }
        },
        itemClick: (Prediction prediction) {
          FocusScope.of(context).unfocus();

          createEventController.searchLocationEditingController.text =
              prediction.description ?? "";
          createEventController.searchLocationEditingController.selection =
              TextSelection.fromPosition(
                  TextPosition(offset: prediction.description?.length ?? 0));

          cp
              .getLatLongFromPlaceId(
                  prediction.placeId.toString(), cp.lc.googlePlace)
              .then((location) {
            LatLng latLng = LatLng(double.parse(location['lat'].toString()),
                double.parse(location['lng'].toString()));
            log(latLng.toString(), name: "LatLng");
            cp.lc.latitude.value = latLng.latitude;
            cp.lc.longitude.value = latLng.longitude;
            cp.lc.moveCameraToCurrentLocation(latLng);
            cp.lc.googleMapController.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(target: latLng, zoom: 15),
              ),
            );
          });
        },
        // seperatedBuilder: Divider(),
        containerHorizontalPadding: 0,

        // OPTIONAL// If you want to customize list view item builder
        itemBuilder: (context, index, Prediction prediction) {
          return Container(
            decoration: BoxDecoration(
                color: whiteColor, borderRadius: BorderRadius.circular(20.r)),
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.location_on),
                SizedBox(
                  width: 7,
                ),
                Expanded(child: Text(prediction.description ?? ""))
              ],
            ),
          );
        },
        // placeType: PlaceType.geocode,
        isCrossBtnShown: true,

        // default 600 ms ,
      ),
    );
  }
}
