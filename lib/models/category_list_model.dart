class CategoryListModel {
  int? id;
  int? userId;
  String? eventCategory;
  String? eventCategoryImage;
  int? priority;
  int? isApproved;
  String? createdAt;
  String? updatedAt;

  CategoryListModel({
    this.id,
    this.userId,
    this.eventCategory,
    this.eventCategoryImage,
    this.isApproved,
    this.priority,
    this.createdAt,
    this.updatedAt,
  });

  CategoryListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventCategory = json['event_category'];
    eventCategoryImage = json['event_category_image'];
    priority = json['priority'];
    isApproved = json['is_approved'];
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
    data['is_approved'] = isApproved;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
