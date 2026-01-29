class VendorProfileModel {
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
  String? countryIOSCode;
  String? countryCode;
  int? isCompleted;
  String? deviceToken;
  int? isVerified;
  int? isDeleted;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? vendorPaymentIntent;

  List<Events>? events;

  VendorProfileModel(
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
      this.countryIOSCode,
      this.countryCode,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.vendorPaymentIntent,
      this.events});

  VendorProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    password = json['password'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    otp = json['otp'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    countryIOSCode = json['country_ISO_code'];
    countryCode = json['country_code'];
    profileImage = json['profile_image'];
    isCompleted = json['is_completed'];
    deviceToken = json['device_token'];
    isVerified = json['is_verified'];
    isDeleted = json['is_deleted'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    vendorPaymentIntent = json['stripe_account_id'];
    if (json['events'] != null) {
      events = <Events>[];
      json['events'].forEach((v) {
        events!.add(Events.fromJson(v));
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
    data['country_ISO_code'] = countryIOSCode;
    data['country_code'] = countryCode;
    data['is_completed'] = isCompleted;
    data['device_token'] = deviceToken;
    data['is_verified'] = isVerified;
    data['is_deleted'] = isDeleted;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['stripe_account_id'] = vendorPaymentIntent;
    if (events != null) {
      data['events'] = events!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Events {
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
  List<Media>? media;
  User? user;
  List<EventActivities>? eventActivities;
  List<EventActivities>? eventPerformers;
  List<EventActivities>? eventSpeakers;

  Events(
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
      this.media,
      this.user,
      this.eventActivities,
      this.eventPerformers,
      this.eventSpeakers});

  Events.fromJson(Map<String, dynamic> json) {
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
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['event_activities'] != null) {
      eventActivities = <EventActivities>[];
      json['event_activities'].forEach((v) {
        eventActivities!.add(EventActivities.fromJson(v));
      });
    }
    if (json['event_performers'] != null) {
      eventPerformers = <EventActivities>[];
      json['event_performers'].forEach((v) {
        eventPerformers!.add(EventActivities.fromJson(v));
      });
    }
    if (json['event_speakers'] != null) {
      eventSpeakers = <EventActivities>[];
      json['event_speakers'].forEach((v) {
        eventSpeakers!.add(EventActivities.fromJson(v));
      });
    }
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (eventActivities != null) {
      data['event_activities'] =
          eventActivities!.map((v) => v.toJson()).toList();
    }
    if (eventPerformers != null) {
      data['event_performers'] =
          eventPerformers!.map((v) => v.toJson()).toList();
    }
    if (eventSpeakers != null) {
      data['event_speakers'] = eventSpeakers!.map((v) => v.toJson()).toList();
    }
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

class EventActivities {
  int? id;
  String? name;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  EventActivities(
      {this.id, this.name, this.sourceId, this.createdAt, this.updatedAt});

  EventActivities.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    sourceId = json['source_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['source_id'] = sourceId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
