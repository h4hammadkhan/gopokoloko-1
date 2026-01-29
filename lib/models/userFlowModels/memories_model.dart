// ignore_for_file: unnecessary_new, prefer_void_to_null

class MemoriesListModel {
  int? id;
  String? galleryId;
  String? userId;
  String? createdAt;
  String? updatedAt;
  Media? media;

  MemoriesListModel({this.id, this.galleryId, this.userId, this.createdAt, this.updatedAt, this.media});

  MemoriesListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    galleryId = json['gallery_id'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    media = json['media'] != null ? new Media.fromJson(json['media']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['gallery_id'] = galleryId;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (media != null) {
      data['media'] = media!.toJson();
    }
    return data;
  }
}

class Media {
  int? id;
  String? path;
  String? userId;
  String? type;
  Null sourceId;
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
