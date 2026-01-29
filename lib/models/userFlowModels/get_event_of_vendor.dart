// ignore_for_file: unnecessary_new, unnecessary_this, prefer_void_to_null

class GetVendorEventUserCategoryModel {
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
  String? bookingId;
  int? ticketCount;
  int? subTotal;
  String? paymentIntent;
  int? discountedPrice;
  int? favourite;
  User? user;
  List<Media>? media;
  EventCategory? evenytCategory;
  List<EventSpeakers>? eventSpeakers;
  List<EventActivities>? eventActivities;
  List<EventPerformers>? eventPerformers;
  List<EventParticipants>? eventParticipants;

  GetVendorEventUserCategoryModel(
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
      this.bookingId,
      this.ticketCount,
      this.subTotal,
      this.paymentIntent,
      this.discountedPrice,
      this.createdAt,
      this.updatedAt,
      this.discounttype,
      this.favourite,
      this.user,
      this.evenytCategory,
      this.media,
      this.eventSpeakers,
      this.eventActivities,
      this.eventParticipants,
      this.eventPerformers});

  GetVendorEventUserCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    name = json['name'];
    category = json['category'];
    date = json['date'];
    time = json['time'];
    location = json['location'];
    bookingId = json['booking_id'];
    ticketCount = json['ticketCount'];
    subTotal = json['subTotal'];
    paymentIntent = json['paymentIntent'];
    discountedPrice = json['discountedAmount'];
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
    favourite = json['favourite'];
    evenytCategory = json['event_category'] != null
        ? new EventCategory.fromJson(json['event_category'])
        : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(new Media.fromJson(v));
      });
    }
    if (json['event_speakers'] != null) {
      eventSpeakers = <EventSpeakers>[];
      json['event_speakers'].forEach((v) {
        eventSpeakers!.add(new EventSpeakers.fromJson(v));
      });
    }
    if (json['event_participants'] != null) {
      eventParticipants = <EventParticipants>[];
      json['event_participants'].forEach((v) {
        eventParticipants!.add(new EventParticipants.fromJson(v));
      });
    }
    if (json['event_activities'] != null) {
      eventActivities = <EventActivities>[];
      json['event_activities'].forEach((v) {
        eventActivities!.add(new EventActivities.fromJson(v));
      });
    }
    if (json['event_performers'] != null) {
      eventPerformers = <EventPerformers>[];
      json['event_performers'].forEach((v) {
        eventPerformers!.add(new EventPerformers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['category'] = this.category;
    data['date'] = this.date;
    data['time'] = this.time;
    data['location'] = this.location;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['discount'] = this.discount;
    data['booking_id'] = this.bookingId;
    data['ticket_count'] = this.ticketCount;
    data['sub_total'] = this.subTotal;
    data['paymentIntent'] = paymentIntent;
    data['discountedAmount'] = discountedPrice;
    data['total_tickets'] = this.totalTickets;
    data['ticket_price'] = this.ticketPrice;
    data['about'] = this.about;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['favourite'] = this.favourite;
    data['discount_type'] = this.discounttype;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.media != null) {
      data['media'] = this.media!.map((v) => v.toJson()).toList();
    }
    if (this.eventSpeakers != null) {
      data['event_speakers'] =
          this.eventSpeakers!.map((v) => v.toJson()).toList();
    }
    if (this.eventParticipants != null) {
      data['event_participants'] =
          this.eventParticipants!.map((v) => v.toJson()).toList();
    }
    if (this.eventActivities != null) {
      data['event_activities'] =
          this.eventActivities!.map((v) => v.toJson()).toList();
    }
    if (this.eventPerformers != null) {
      data['event_performers'] =
          this.eventPerformers!.map((v) => v.toJson()).toList();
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
  int? priority;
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
    priority = json['priority'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['event_category'] = this.eventCategory;
    data['is_approved'] = this.isApproved;
    data['event_category_image'] = this.eventCategoryImage;
    data['priority'] = this.priority;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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
    data['id'] = this.id;
    data['path'] = this.path;
    data['user_id'] = this.userId;
    data['type'] = this.type;
    data['source_id'] = this.sourceId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class EventSpeakers {
  int? id;
  String? name;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  EventSpeakers(
      {this.id, this.name, this.sourceId, this.createdAt, this.updatedAt});

  EventSpeakers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    sourceId = json['source_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['source_id'] = this.sourceId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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
    data['id'] = this.id;
    data['name'] = this.name;
    data['source_id'] = this.sourceId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class EventPerformers {
  int? id;
  String? name;
  String? sourceId;
  String? createdAt;
  String? updatedAt;

  EventPerformers(
      {this.id, this.name, this.sourceId, this.createdAt, this.updatedAt});

  EventPerformers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    sourceId = json['source_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['source_id'] = this.sourceId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['source_id'] = this.sourceId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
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
  IsMiBlockedByHim? isBlockedByMe;
  IsMiBlockedByHim? isMiBlockedByHim;

  User(
      {this.id,
      this.email,
      this.userName,
      this.password,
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
      this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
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
    isBlockedByMe = json['is_blocked_by_me'] != null
        ? IsMiBlockedByHim.fromJson(json['is_blocked_by_me'])
        : null;
    isMiBlockedByHim = json['is_mi_blocked_by_him'] != null
        ? IsMiBlockedByHim.fromJson(json['is_mi_blocked_by_him'])
        : null;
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
    data['otp_expires_at'] = this.otpExpiresAt;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['profile_image'] = this.profileImage;
    data['is_completed'] = this.isCompleted;
    data['device_token'] = this.deviceToken;
    data['is_verified'] = this.isVerified;
    data['is_deleted'] = this.isDeleted;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (isBlockedByMe != null) {
      data['is_bloked_by_me'] = isBlockedByMe!.toJson();
    }
    if (isMiBlockedByHim != null) {
      data['is_mi_blocked_by_him'] = isMiBlockedByHim!.toJson();
    }
    return data;
  }
}

class IsMiBlockedByHim {
  int? id;
  int? blockBy;
  int? blockTo;
  String? createdAt;
  String? updatedAt;

  IsMiBlockedByHim(
      {this.id, this.blockBy, this.blockTo, this.createdAt, this.updatedAt});

  IsMiBlockedByHim.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    blockBy = json['block_by'];
    blockTo = json['block_to'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['block_by'] = blockBy;
    data['block_to'] = blockTo;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
