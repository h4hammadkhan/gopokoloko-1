// ignore_for_file: prefer_null_aware_operators

class VendorTicketDetailedModel {
  int? id;
  String? userId;
  String? sourceId;
  int? count;
  String? vendorId;
  String? price;
  String? createdAt;
  String? updatedAt;
  User? user;
  Event? event;

  VendorTicketDetailedModel({this.id, this.userId, this.sourceId, this.count, this.vendorId, this.price, this.createdAt, this.updatedAt, this.user, this.event});

  VendorTicketDetailedModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    sourceId = json['source_id'];
    count = json['count'];
    vendorId = json['vendor_id'];
    price = json['price'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    event = json['event'] != null ? Event.fromJson(json['event']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_id'] = userId;
    data['source_id'] = sourceId;
    data['count'] = count;
    data['vendor_id'] = vendorId;
    data['price'] = price;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) data['user'] = user!.toJson();
    if (event != null) data['event'] = event!.toJson();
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
  String? otpExpiresAt;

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
      this.updatedAt,
      this.otpExpiresAt});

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
    otpExpiresAt = json['otp_expires_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
    data['otp_expires_at'] = otpExpiresAt;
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
  String? createdAt;
  String? updatedAt;
  String? discountType;
  User? user;
  List<Media>? media;
  List<EventActivities>? eventActivities;
  List<EventPerformers>? eventPerformers;
  List<EventSpeakers>? eventSpeakers;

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
      this.createdAt,
      this.updatedAt,
      this.discountType,
      this.user,
      this.media,
      this.eventActivities,
      this.eventPerformers,
      this.eventSpeakers});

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
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    discountType = json['discount_type'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    media = json['media'] != null ? json['media'].map<Media>((v) => Media.fromJson(v)).toList() : null;
    eventActivities = json['event_activities'] != null ? json['event_activities'].map<EventActivities>((v) => EventActivities.fromJson(v)).toList() : null;
    eventPerformers = json['event_performers'] != null ? json['event_performers'].map<EventPerformers>((v) => EventPerformers.fromJson(v)).toList() : null;
    eventSpeakers = json['event_speakers'] != null ? json['event_speakers'].map<EventSpeakers>((v) => EventSpeakers.fromJson(v)).toList() : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['discount_type'] = discountType;
    if (user != null) data['user'] = user!.toJson();
    if (media != null) data['media'] = media!.map((v) => v.toJson()).toList();
    if (eventActivities != null) data['event_activities'] = eventActivities!.map((v) => v.toJson()).toList();
    if (eventPerformers != null) data['event_performers'] = eventPerformers!.map((v) => v.toJson()).toList();
    if (eventSpeakers != null) data['event_speakers'] = eventSpeakers!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = {};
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

class EventActivities {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  EventActivities({this.id, this.name, this.createdAt, this.updatedAt});

  EventActivities.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class EventPerformers {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  EventPerformers({this.id, this.name, this.createdAt, this.updatedAt});

  EventPerformers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class EventSpeakers {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  EventSpeakers({this.id, this.name, this.createdAt, this.updatedAt});

  EventSpeakers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
