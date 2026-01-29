class NotificatioModel {
  int? id;
  String? body;
  String? text;
  int? sourceId;
  int? senderId;
  String? type;
  String? relatedId;
  String? relatedType;
  String? createdAt;
  String? updatedAt;
  Sender? sender;
  ReceivedNotification? receivedNotification;

  NotificatioModel({
    id,
    body,
    text,
    sourceId,
    senderId,
    type,
    relatedId,
    relatedType,
    createdAt,
    updatedAt,
    sender,
    receivedNotification,
  });

  NotificatioModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    body = json['body'];
    text = json['text'];
    sourceId = json['source_id'];
    senderId = json['sender_id'];
    type = json['type'];
    relatedId = json['related_id'];
    relatedType = json['related_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
    receivedNotification = json['received_notification'] != null
        ? ReceivedNotification.fromJson(json['received_notification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['body'] = body;
    data['text'] = text;
    data['source_id'] = sourceId;
    data['sender_id'] = senderId;
    data['type'] = type;
    data['related_id'] = relatedId;
    data['related_type'] = relatedType;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    if (receivedNotification != null) {
      data['received_notification'] = receivedNotification!.toJson();
    }

    return data;
  }
}

class Sender {
  int? id;
  String? email;
  String? userName;
  String? password;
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
  int? notificationReceivable;
  int? isSubscribed;
  String? subscriptionExpiresAt;

  Sender(
      {id,
      email,
      userName,
      password,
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
      notificationReceivable,
      isSubscribed,
      subscriptionExpiresAt});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    password = json['password'];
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
    notificationReceivable = json['notification_receivable'];
    isSubscribed = json['is_subscribed'];
    subscriptionExpiresAt = json['subscription_expires_at'];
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
    data['notification_receivable'] = notificationReceivable;
    data['is_subscribed'] = isSubscribed;
    data['subscription_expires_at'] = subscriptionExpiresAt;
    return data;
  }
}

class ReceivedNotification {
  int? id;
  int? notificationId;
  int? receiverId;
  int? isSeen;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  ReceivedNotification(
      {id,
      notificationId,
      receiverId,
      isSeen,
      createdAt,
      updatedAt,
      deletedAt});

  ReceivedNotification.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notificationId = json['notification_id'];
    receiverId = json['receiver_id'];
    isSeen = json['is_seen'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['notification_id'] = notificationId;
    data['receiver_id'] = receiverId;
    data['is_seen'] = isSeen;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
