class ReportedUsersModel {
  int? id;
  int? reportedBy;
  int? reportedTo;
  String? sourceId;
  String? type;
  String? reason;
  String? description;
  String? createdAt;
  String? updatedAt;
  ReportedTo? reportedUser;

  ReportedUsersModel(
      {this.id,
      this.reportedBy,
      this.reportedTo,
      this.sourceId,
      this.type,
      this.reason,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.reportedUser});

  ReportedUsersModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reportedBy = json['reported_by'];
    reportedTo = json['reported_to'];
    sourceId = json['source_id'];
    type = json['type'];
    reason = json['reason'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reportedUser = json['ReportedTo'] != null
        ? ReportedTo.fromJson(json['ReportedTo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reported_by'] = reportedBy;
    data['reported_to'] = reportedTo;
    data['source_id'] = sourceId;
    data['type'] = type;
    data['reason'] = reason;
    data['description'] = description;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (reportedUser != null) {
      data['ReportedTo'] = reportedUser!.toJson();
    }
    return data;
  }
}

class ReportedTo {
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

  ReportedTo(
      {this.id,
      this.email,
      this.userName,
      this.phoneNumber,
      this.role,
      this.otp,
      this.otpExpiresAt,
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
      this.stripeAccountId,
      this.paymentMethodId,
      this.countryISOCode,
      this.countryCode,
      this.isStripConnected});

  ReportedTo.fromJson(Map<String, dynamic> json) {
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
