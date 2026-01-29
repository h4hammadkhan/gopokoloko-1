import 'package:get/get.dart';

class BlockedUserModel {
  int? id;
  int? blockBy;
  int? blockTo;
  String? createdAt;
  String? updatedAt;
  UserBlockTo? userBlockTo;
  RxBool loading = RxBool(false);

  BlockedUserModel(
      {id,
      blockBy,
      blockTo,
      createdAt,
      updatedAt,
      userBlockTo,
      loading = false});

  BlockedUserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    blockBy = json['block_by'];
    blockTo = json['block_to'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userBlockTo = json['user_block_to'] != null
        ? UserBlockTo.fromJson(json['user_block_to'])
        : null;
    loading = RxBool(false);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['block_by'] = blockBy;
    data['block_to'] = blockTo;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (userBlockTo != null) {
      data['user_block_to'] = userBlockTo!.toJson();
    }
    data["loading"] = loading;
    return data;
  }
}

class UserBlockTo {
  int? id;
  String? email;
  String? userName;
  String? phoneNumber;
  String? role;
  int? otp;
  String? otpExpiresAt;
  String? longitude;
  String? latitude;
  String? profileImage;
  int? isCompleted;
  String? deviceToken;
  int? isVerified;
  int? isDeleted;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? stripeAccountId;
  String? paymentMethodId;
  String? countryISOCode;
  String? countryCode;
  int? isStripConnected;

  UserBlockTo(
      {id,
      email,
      userName,
      phoneNumber,
      role,
      otp,
      otpExpiresAt,
      longitude,
      latitude,
      profileImage,
      isCompleted,
      deviceToken,
      isVerified,
      isDeleted,
      isActive,
      createdAt,
      updatedAt,
      stripeAccountId,
      paymentMethodId,
      countryISOCode,
      countryCode,
      isStripConnected});

  UserBlockTo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    otp = json['otp'];
    otpExpiresAt = json['otp_expires_at'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    profileImage = json['profile_image'];
    isCompleted = json['is_completed'];
    deviceToken = json['device_token'];
    isVerified = json['is_verified'];
    isDeleted = json['is_deleted'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    stripeAccountId = json['stripe_account_id'];
    paymentMethodId = json['payment_method_id'];
    countryISOCode = json['country_ISO_code'];
    countryCode = json['country_code'];
    isStripConnected = json['is_strip_connected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['user_name'] = userName;
    data['phone_number'] = phoneNumber;
    data['role'] = role;
    data['otp'] = otp;
    data['otp_expires_at'] = otpExpiresAt;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['profile_image'] = profileImage;
    data['is_completed'] = isCompleted;
    data['device_token'] = deviceToken;
    data['is_verified'] = isVerified;
    data['is_deleted'] = isDeleted;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['stripe_account_id'] = stripeAccountId;
    data['payment_method_id'] = paymentMethodId;
    data['country_ISO_code'] = countryISOCode;
    data['country_code'] = countryCode;
    data['is_strip_connected'] = isStripConnected;
    return data;
  }
}
