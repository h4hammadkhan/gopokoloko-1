class GetVendorOwnEventModel {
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
  String? discounttype;
  int? soldticket;
  User? user;
  List<Media>? media;
  List<EventData>? eventSpeakers;
  List<EventData>? eventPerformers;
  List<EventData>? eventActivities;
  List<EventParticipants>? eventParticipants;
  VendorEventCategory? eventCategory;

  GetVendorOwnEventModel(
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
      this.user,
      this.discounttype,
      this.media,
      this.eventSpeakers,
      this.eventPerformers,
      this.soldticket,
      this.eventParticipants,
      this.eventActivities,
      this.eventCategory});

  GetVendorOwnEventModel.fromJson(Map<String, dynamic> json) {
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
    discounttype = json['discount_type'];
    soldticket = json['total_sold_tickets'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    if (json['event_speakers'] != null) {
      eventSpeakers = <EventData>[];
      json['event_speakers'].forEach((v) {
        eventSpeakers!.add(EventData.fromJson(v));
      });
    }
    if (json['event_participants'] != null) {
      eventParticipants = <EventParticipants>[];
      json['event_participants'].forEach((v) {
        eventParticipants!.add(EventParticipants.fromJson(v));
      });
    }
    if (json['event_performers'] != null) {
      eventPerformers = <EventData>[];
      json['event_performers'].forEach((v) {
        eventPerformers!.add(EventData.fromJson(v));
      });
    }
    if (json['event_activities'] != null) {
      eventActivities = <EventData>[];
      json['event_activities'].forEach((v) {
        eventActivities!.add(EventData.fromJson(v));
      });
    }
    eventCategory = json['event_category'] != null
        ? VendorEventCategory.fromJson(json['event_category'])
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['discount_type'] = discounttype;
    data['total_sold_tickets'] = soldticket;

    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    if (eventSpeakers != null) {
      data['event_speakers'] = eventSpeakers!.map((v) => v.toJson()).toList();
    }
    if (eventParticipants != null) {
      data['event_participants'] =
          eventParticipants!.map((v) => v.toJson()).toList();
    }
    if (eventPerformers != null) {
      data['event_performers'] =
          eventPerformers!.map((v) => v.toJson()).toList();
    }
    if (eventActivities != null) {
      data['event_activities'] =
          eventActivities!.map((v) => v.toJson()).toList();
    }
    if (eventCategory != null) {
      data['event_category'] = eventCategory!.toJson();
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

class EventData {
  int? id;
  String? name;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  EventData(
      {this.id, this.name, this.sourceId, this.createdAt, this.updatedAt});

  EventData.fromJson(Map<String, dynamic> json) {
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

class EventParticipants {
  int? id;
  int? userId;
  int? sourceId;
  String? createdAt;
  String? updatedAt;
  User? user;

  EventParticipants(
      {this.id,
      this.userId,
      this.sourceId,
      this.createdAt,
      this.updatedAt,
      this.user});

  EventParticipants.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    sourceId = json['source_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['source_id'] = sourceId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class VendorEventCategory {
  int? id;
  int? userId;
  String? eventCategory;
  String? eventCategoryImage;
  String? customCategory;
  int? priority;
  String? createdAt;
  String? updatedAt;

  VendorEventCategory(
      {this.id,
      this.userId,
      this.eventCategory,
      this.customCategory,
      this.eventCategoryImage,
      this.priority,
      this.createdAt,
      this.updatedAt});

  VendorEventCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventCategory = json['event_category'];
    eventCategoryImage = json['event_category_image'];
    priority = json['priority'];
    customCategory = json['custom_category'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['event_category'] = eventCategory;
    data['event_category_image'] = eventCategoryImage;
    data['priority'] = priority;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
