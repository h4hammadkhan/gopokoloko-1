class UserDetailModel {
  String? deviceToken;
  int? id;
  String? email;
  String? userName;
  String? phoneNumber;
  String? role;
  int? otp;
  String? longitude;
  String? latitude;
  String? profileImage;
  String? countryIOSCode;
  String? countryCode;
  int? isCompleted;
  int? isVerified;
  int? isDeleted;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? stripeAccountId;
  bool? isStripConnected;
  String? onboardingUrl;

  UserDetailModel({
    this.deviceToken,
    this.id,
    this.email,
    this.userName,
    this.phoneNumber,
    this.role,
    this.otp,
    this.longitude,
    this.latitude,
    this.countryIOSCode,
    this.countryCode,
    this.profileImage,
    this.isCompleted,
    this.isVerified,
    this.isDeleted,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.stripeAccountId,
    this.isStripConnected,
    this.onboardingUrl,
  });

  UserDetailModel.fromJson(Map<String, dynamic> json) {
    deviceToken = json['device_token'];
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    otp = json['otp'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    countryIOSCode = json['country_ISO_code'];
    countryCode = json['country_code'];
    profileImage = json['profile_image'];
    isCompleted = json['is_completed'];
    isVerified = json['is_verified'];
    isDeleted = json['is_deleted'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    stripeAccountId = json['stripe_account_id'];
    isStripConnected =
        bool.tryParse(json['is_strip_connected'].toString()) ?? false;
    onboardingUrl = json['onboarding_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['device_token'] = deviceToken;
    data['id'] = id;
    data['email'] = email;
    data['user_name'] = userName;
    data['phone_number'] = phoneNumber;
    data['role'] = role;
    data['otp'] = otp;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['country_ISO_code'] = countryIOSCode;
    data['country_code'] = countryCode;
    data['profile_image'] = profileImage;
    data['is_completed'] = isCompleted;
    data['is_verified'] = isVerified;
    data['is_deleted'] = isDeleted;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['stripe_account_id'] = stripeAccountId;
    data['onboarding_url'] = onboardingUrl;
    data['is_strip_connected'] = isStripConnected;
    return data;
  }
}
