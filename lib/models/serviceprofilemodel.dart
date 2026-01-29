import 'package:gopokoloko/models/service_provider_model.dart';

class ServiceProfileModel {
  int? id;
  String? email;
  String? userName;
  String? password;
  String? phoneNumber;
  String? role;
  int? otp;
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
  List<GetServiceProviderModel>? services;

  ServiceProfileModel(
      {this.id,
      this.email,
      this.userName,
      this.password,
      this.phoneNumber,
      this.role,
      this.otp,
      this.longitude,
      this.latitude,
      this.profileImage,
      this.isCompleted,
      this.deviceToken,
      this.isVerified,
      this.isDeleted,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.services});

  ServiceProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    password = json['password'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    otp = json['otp'];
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
    if (json['services'] != null) {
      services = <GetServiceProviderModel>[];
      json['services'].forEach((v) {
        services!.add(GetServiceProviderModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['user_name'] = userName;
    data['password'] = password;
    data['phone_number'] = phoneNumber;
    data['role'] = role;
    data['otp'] = otp;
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
    if (services != null) {
      data['services'] = services!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
