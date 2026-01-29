class GetServiceProviderModel {
  int? id;
  String? userId;
  String? phoneNumber;
  String? email;
  String? serviceName;
  String? longitude;
  String? latitude;
  String? about;
  String? createdAt;
  String? updatedAt;
  User? user;
  List<Media>? media;

  GetServiceProviderModel({this.id, this.userId, this.phoneNumber, this.email, this.serviceName, this.longitude, this.latitude, this.about, this.createdAt, this.updatedAt, this.user, this.media});

  GetServiceProviderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    phoneNumber = json['phone_number'];
    email = json['email'];
    serviceName = json['service_name'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    about = json['about'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['phone_number'] = phoneNumber;
    data['email'] = email;
    data['service_name'] = serviceName;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['about'] = about;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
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

  User(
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
      this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}

class Media {
  int? id;
  String? path;
  String? userId;
  String? type;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  Media({this.id, this.path, this.userId, this.type, this.sourceId, this.createdAt, this.updatedAt});

  Media.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    path = json['path'];
    userId = json['user_id'];
    type = json['type'];
    sourceId = json['source_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['path'] = path;
    data['user_id'] = userId;
    data['type'] = type;
    data['source_id'] = sourceId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
