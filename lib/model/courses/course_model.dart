class CourseModel {
  List<Courses>? courses;
  Pagination? pagination;

  CourseModel({this.courses, this.pagination});

  CourseModel.fromJson(Map<String, dynamic> json) {
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(Courses.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (courses != null) {
      data['courses'] = courses!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Courses {
  int? id;
  int? programId;
  String? name;
  String? title;
  String? shortDes;
  bool? isDraft;
  bool? isPublished;
  String? image;
  String? createdAt;
  String? updatedAt;

  Courses(
      {this.id,
      this.programId,
      this.name,
      this.title,
      this.shortDes,
      this.isDraft,
      this.isPublished,
      this.image,
      this.createdAt,
      this.updatedAt});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    programId = json['program_id'];
    name = json['name'];
    title = json['title'];
    shortDes = json['short_des'];
    isDraft = json['is_draft'];
    isPublished = json['is_published'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['program_id'] = programId;
    data['name'] = name;
    data['title'] = title;
    data['short_des'] = shortDes;
    data['is_draft'] = isDraft;
    data['is_published'] = isPublished;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalItems;
  bool? hasNext;
  bool? hasPrev;

  Pagination(
      {this.currentPage,
      this.totalPages,
      this.totalItems,
      this.hasNext,
      this.hasPrev});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalItems = json['totalItems'];
    hasNext = json['hasNext'];
    hasPrev = json['hasPrev'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalItems'] = totalItems;
    data['hasNext'] = hasNext;
    data['hasPrev'] = hasPrev;
    return data;
  }
}
