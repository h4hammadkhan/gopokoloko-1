// ignore_for_file: unnecessary_this

class UserProfileModel {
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
  String? countryIOSCode;
  String? countryCode;
  String? createdAt;
  String? updatedAt;
  String? otpExpiresAt;

  UserProfileModel(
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
      this.countryIOSCode,
      this.countryCode,
      this.createdAt,
      this.updatedAt,
      this.otpExpiresAt});

  UserProfileModel.fromJson(Map<String, dynamic> json) {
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
    countryIOSCode = json['country_ISO_code'];
    countryCode = json['country_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    otpExpiresAt = json['otp_expires_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['email'] = this.email;
    data['user_name'] = this.userName;
    data['password'] = this.password;
    data['phone_number'] = this.phoneNumber;
    data['role'] = this.role;
    data['otp'] = this.otp;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['profile_image'] = this.profileImage;
    data['is_completed'] = this.isCompleted;
    data['device_token'] = this.deviceToken;
    data['is_verified'] = this.isVerified;
    data['is_deleted'] = this.isDeleted;
    data['is_active'] = this.isActive;
    data['country_ISO_code'] = countryIOSCode;
    data['country_code'] = countryCode;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['otp_expires_at'] = this.otpExpiresAt;
    return data;
  }
}
