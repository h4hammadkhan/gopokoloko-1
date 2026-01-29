class PurchaseTicketModel {
  int? id;
  String? userId;
  String? sourceId;
  int? count;
  String? vendorId;
  String? price;
  DateTime? createdAt;
  DateTime? updatedAt;
  User? user;
  Event? event;

  PurchaseTicketModel({
    this.id,
    this.userId,
    this.sourceId,
    this.count,
    this.vendorId,
    this.price,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.event,
  });

  factory PurchaseTicketModel.fromJson(Map<String, dynamic> json) {
    return PurchaseTicketModel(
      id: json['id'],
      userId: json['user_id'],
      sourceId: json['source_id'],
      count: json['count'],
      vendorId: json['vendor_id'],
      price: json['price'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      event: json['event'] != null ? Event.fromJson(json['event']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'source_id': sourceId,
      'count': count,
      'vendor_id': vendorId,
      'price': price,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'user': user?.toJson(),
      'event': event?.toJson(),
    };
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
  DateTime? createdAt;
  DateTime? updatedAt;

  User({
    this.id,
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
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      userName: json['user_name'],
      password: json['password'],
      phoneNumber: json['phone_number'],
      role: json['role'],
      otp: json['otp'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      profileImage: json['profile_image'],
      isCompleted: json['is_completed'],
      deviceToken: json['device_token'],
      isVerified: json['is_verified'],
      isDeleted: json['is_deleted'],
      isActive: json['is_active'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'user_name': userName,
      'password': password,
      'phone_number': phoneNumber,
      'role': role,
      'otp': otp,
      'longitude': longitude,
      'latitude': latitude,
      'profile_image': profileImage,
      'is_completed': isCompleted,
      'device_token': deviceToken,
      'is_verified': isVerified,
      'is_deleted': isDeleted,
      'is_active': isActive,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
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
  DateTime? createdAt;
  DateTime? updatedAt;
  List<EventPerformer>? eventPerformers;
  List<EventSpeaker>? eventSpeakers;
  List<EventActivity>? eventActivities;

  Event({
    this.id,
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
    this.eventPerformers,
    this.eventSpeakers,
    this.eventActivities,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      category: json['category'],
      date: json['date'],
      time: json['time'],
      location: json['location'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      discount: json['discount'],
      totalTickets: json['total_tickets'],
      ticketPrice: json['ticket_price'],
      about: json['about'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      eventPerformers: (json['event_performers'] as List<dynamic>?)?.map((e) => EventPerformer.fromJson(e)).toList(),
      eventSpeakers: (json['event_speakers'] as List<dynamic>?)?.map((e) => EventSpeaker.fromJson(e)).toList(),
      eventActivities: (json['event_activities'] as List<dynamic>?)?.map((e) => EventActivity.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'category': category,
      'date': date,
      'time': time,
      'location': location,
      'longitude': longitude,
      'latitude': latitude,
      'discount': discount,
      'total_tickets': totalTickets,
      'ticket_price': ticketPrice,
      'about': about,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'event_performers': eventPerformers?.map((e) => e.toJson()).toList(),
      'event_speakers': eventSpeakers?.map((e) => e.toJson()).toList(),
      'event_activities': eventActivities?.map((e) => e.toJson()).toList(),
    };
  }
}

class EventPerformer {
  int? id;
  String? name;
  String? sourceId;
  DateTime? createdAt;
  DateTime? updatedAt;

  EventPerformer({
    this.id,
    this.name,
    this.sourceId,
    this.createdAt,
    this.updatedAt,
  });

  factory EventPerformer.fromJson(Map<String, dynamic> json) {
    return EventPerformer(
      id: json['id'],
      name: json['name'],
      sourceId: json['source_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'source_id': sourceId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class EventSpeaker {
  int? id;
  String? name;
  String? sourceId;
  DateTime? createdAt;
  DateTime? updatedAt;

  EventSpeaker({
    this.id,
    this.name,
    this.sourceId,
    this.createdAt,
    this.updatedAt,
  });

  factory EventSpeaker.fromJson(Map<String, dynamic> json) {
    return EventSpeaker(
      id: json['id'],
      name: json['name'],
      sourceId: json['source_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'source_id': sourceId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class EventActivity {
  int? id;
  String? name;
  String? sourceId;
  DateTime? createdAt;
  DateTime? updatedAt;

  EventActivity({
    this.id,
    this.name,
    this.sourceId,
    this.createdAt,
    this.updatedAt,
  });

  factory EventActivity.fromJson(Map<String, dynamic> json) {
    return EventActivity(
      id: json['id'],
      name: json['name'],
      sourceId: json['source_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'source_id': sourceId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
