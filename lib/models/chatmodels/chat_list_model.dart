// ignore_for_file: prefer_void_to_null, unnecessary_question_mark

class ChatInboxListModel {
  int? id;
  int? userId;
  int? addresserId;
  String? conversationId;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;
  User? user;
  LastMessage? lastMessage;
  int? unreadCount;

  ChatInboxListModel(
      {this.id,
      this.userId,
      this.addresserId,
      this.conversationId,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.user,
      this.lastMessage,
      this.unreadCount});

  ChatInboxListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    addresserId = json['addresser_id'];
    conversationId = json['conversation_id'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    lastMessage = json['last_message'] != null
        ? LastMessage.fromJson(json['last_message'])
        : null;
    unreadCount = json['unread_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['addresser_id'] = addresserId;
    data['conversation_id'] = conversationId;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (lastMessage != null) {
      data['last_message'] = lastMessage!.toJson();
    }
    data['unread_count'] = unreadCount;
    return data;
  }
}

class User {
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
  IsMiBlockedByHim? isBlockedByMe;
  IsMiBlockedByHim? isMiBlockedByHim;

  User(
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
      this.isBlockedByMe,
      this.isMiBlockedByHim});

  User.fromJson(Map<String, dynamic> json) {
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
    isBlockedByMe = json['is_blocked_by_me'] != null
        ? IsMiBlockedByHim.fromJson(json['is_blocked_by_me'])
        : null;
    isMiBlockedByHim = json['is_mi_blocked_by_him'] != null
        ? IsMiBlockedByHim.fromJson(json['is_mi_blocked_by_him'])
        : null;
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

class LastMessage {
  int? id;
  int? senderId;
  int? receiverId;
  Null? parentId;
  String? conversationId;
  String? fileType;
  String? message;
  Null? media;
  int? isSeen;
  int? deleteForEveryone;
  int? deleteBy;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

  LastMessage(
      {this.id,
      this.senderId,
      this.receiverId,
      this.parentId,
      this.conversationId,
      this.fileType,
      this.message,
      this.media,
      this.isSeen,
      this.deleteForEveryone,
      this.deleteBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  LastMessage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    parentId = json['parent_id'];
    conversationId = json['conversation_id'];
    fileType = json['file_type'];
    message = json['message'];
    media = json['media'];
    isSeen = json['is_seen'];
    deleteForEveryone = json['delete_for_everyone'];
    deleteBy = json['delete_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    data['parent_id'] = parentId;
    data['conversation_id'] = conversationId;
    data['file_type'] = fileType;
    data['message'] = message;
    data['media'] = media;
    data['is_seen'] = isSeen;
    data['delete_for_everyone'] = deleteForEveryone;
    data['delete_by'] = deleteBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
