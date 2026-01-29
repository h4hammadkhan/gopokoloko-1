class ReportedEventModel {
  int? id;
  int? reportedBy;
  int? reportedTo;
  int? sourceId;
  String? type;
  String? reason;
  String? description;
  String? createdAt;
  String? updatedAt;
  ReportedBy? reportedUserBy;
  Event? event;
  ReportedTo? reportedUserTo;
  List<Media>? media;
  int? totalCount;

  ReportedEventModel(
      {this.id,
      this.reportedBy,
      this.reportedTo,
      this.sourceId,
      this.type,
      this.reason,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.reportedUserBy,
      this.event,
      this.reportedUserTo,
      this.media,
      this.totalCount});

  ReportedEventModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reportedBy = json['reported_by'];
    reportedTo = json['reported_to'];
    sourceId = json['source_id'];
    type = json['type'];
    reason = json['reason'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reportedUserBy = json['ReportedBy'] != null
        ? ReportedBy.fromJson(json['ReportedBy'])
        : null;
    event = json['Event'] != null ? Event.fromJson(json['Event']) : null;
    reportedUserTo = json['ReportedTo'] != null
        ? ReportedTo.fromJson(json['ReportedTo'])
        : null;
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    totalCount = json['total_count'];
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
    if (reportedUserBy != null) {
      data['ReportedBy'] = reportedUserBy!.toJson();
    }
    if (event != null) {
      data['Event'] = event!.toJson();
    }
    if (reportedUserTo != null) {
      data['ReportedTo'] = reportedUserTo!.toJson();
    }
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    data['total_count'] = totalCount;
    return data;
  }
}

class ReportedBy {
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

  ReportedBy(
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

  ReportedBy.fromJson(Map<String, dynamic> json) {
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

class Event {
  int? id;
  String? userId;
  String? name;
  String? category;
  String? date;
  String? time;
  String? location;
  String? longitude;
  String? latitude;
  String? discount;
  String? totalTickets;
  String? ticketPrice;
  String? about;
  String? status;
  String? discountType;
  String? createdAt;
  String? updatedAt;
  String? productId;
  EventCategory? eventCategory;

  Event(
      {this.id,
      this.userId,
      this.name,
      this.category,
      this.date,
      this.time,
      this.location,
      this.longitude,
      this.latitude,
      this.discount,
      this.totalTickets,
      this.ticketPrice,
      this.about,
      this.status,
      this.discountType,
      this.createdAt,
      this.updatedAt,
      this.productId,
      this.eventCategory});

  Event.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    name = json['name'];
    category = json['category'];
    date = json['date'];
    time = json['time'];
    location = json['location'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    discount = json['discount'];
    totalTickets = json['total_tickets'];
    ticketPrice = json['ticket_price'];
    about = json['about'];
    status = json['status'];
    discountType = json['discount_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    productId = json['product_id'];
    eventCategory = json['event_category'] != null
        ? EventCategory.fromJson(json['event_category'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['name'] = name;
    data['category'] = category;
    data['date'] = date;
    data['time'] = time;
    data['location'] = location;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['discount'] = discount;
    data['total_tickets'] = totalTickets;
    data['ticket_price'] = ticketPrice;
    data['about'] = about;
    data['status'] = status;
    data['discount_type'] = discountType;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['product_id'] = productId;
    if (eventCategory != null) {
      data['event_category'] = eventCategory!.toJson();
    }
    return data;
  }
}

class EventCategory {
  int? id;
  int? userId;
  String? eventCategory;
  int? isApproved;
  String? eventCategoryImage;
  String? priority;
  String? createdAt;
  String? updatedAt;

  EventCategory(
      {this.id,
      this.userId,
      this.eventCategory,
      this.isApproved,
      this.eventCategoryImage,
      this.priority,
      this.createdAt,
      this.updatedAt});

  EventCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventCategory = json['event_category'];
    isApproved = json['is_approved'];
    eventCategoryImage = json['event_category_image'];
    priority = json['priority'].toString();
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['event_category'] = eventCategory;
    data['is_approved'] = isApproved;
    data['event_category_image'] = eventCategoryImage;
    data['priority'] = priority;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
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

class Media {
  int? id;
  String? path;
  String? userId;
  String? type;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  Media(
      {this.id,
      this.path,
      this.userId,
      this.type,
      this.sourceId,
      this.createdAt,
      this.updatedAt});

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
