class ChatMessage {
  Receiver? messageReceiver;
  List<ChatListModel>? chatListModel;

  ChatMessage(this.messageReceiver, this.chatListModel);
  ChatMessage.fromJson(Map<String, dynamic> json) {
    if (json['result_response'] != null) {
      chatListModel = <ChatListModel>[];
      json['result_response'].forEach((v) {
        chatListModel!.add(ChatListModel.fromJson(v));
      });
    }

    messageReceiver = json['message_reciever'] != null
        ? Receiver.fromJson(json['message_reciever'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (chatListModel != null) {
      data['result_response'] = chatListModel!.map((v) => v.toJson()).toList();
    }
    if (messageReceiver != null) {
      data['message_receiver'] = messageReceiver!.toJson();
    }

    return data;
  }
}

class ChatListModel {
  int? id;
  int? senderId;
  int? receiverId;
  String? conversationId;
  String? fileType;
  String? message;
  int? isSeen;
  int? deleteForEveryone;
  int? deleteBy;
  String? createdAt;
  String? updatedAt;
  Sender? sender;
  Receiver? receiver;

  ChatListModel({
    this.id,
    this.senderId,
    this.receiverId,
    this.conversationId,
    this.fileType,
    this.message,
    this.isSeen,
    this.deleteForEveryone,
    this.deleteBy,
    this.createdAt,
    this.updatedAt,
    this.sender,
    this.receiver,
  });

  ChatListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    conversationId = json['conversation_id'];
    fileType = json['file_type'];
    message = json['message'];
    isSeen = json['is_seen'];
    deleteForEveryone = json['delete_for_everyone'];
    deleteBy = json['delete_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
    receiver =
        json['receiver'] != null ? Receiver.fromJson(json['receiver']) : null;
    // messageReceiver = json['receiver'] != null
    //     ? Receiver.fromJson(json['message_receiver'])
    //     : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    data['conversation_id'] = conversationId;
    data['file_type'] = fileType;
    data['message'] = message;
    data['is_seen'] = isSeen;
    data['delete_for_everyone'] = deleteForEveryone;
    data['delete_by'] = deleteBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    if (receiver != null) {
      data['receiver'] = receiver!.toJson();
    }
    // if (messageReceiver != null) {
    //   data['message_receiver'] = messageReceiver!.toJson();
    // }
    return data;
  }
}

class Sender {
  int? id;
  String? email;
  String? userName;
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
  IsMiBlockedByHim? isBlockedByMe;
  IsMiBlockedByHim? isMiBlockedByHim;

  Sender(
      {this.id,
      this.email,
      this.userName,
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
      this.isBlockedByMe,
      this.isMiBlockedByHim});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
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

class Receiver {
  int? id;
  String? email;
  String? userName;
  String? phoneNumber;
  String? role;
  int? otp;
  String? longitude;
  String? latitude;
  String? profileImage;
  int? isCompleted;
  int? isVerified;
  int? isDeleted;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  IsMiBlockedByHim? isBlockedByMe;
  IsMiBlockedByHim? isMiBlockedByHim;

  Receiver(
      {this.id,
      this.email,
      this.userName,
      this.phoneNumber,
      this.role,
      this.otp,
      this.longitude,
      this.latitude,
      this.profileImage,
      this.isCompleted,
      this.isVerified,
      this.isDeleted,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.isBlockedByMe,
      this.isMiBlockedByHim});

  Receiver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    otp = json['otp'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    profileImage = json['profile_image'];
    isCompleted = json['is_completed'];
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
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['profile_image'] = profileImage;
    data['is_completed'] = isCompleted;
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
