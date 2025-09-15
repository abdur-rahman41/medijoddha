class MedicalCollegeModel {
  List<Colleges>? colleges;
  Pagination? pagination;

  MedicalCollegeModel({this.colleges, this.pagination});

  MedicalCollegeModel.fromJson(Map<String, dynamic> json) {
    if (json['colleges'] != null) {
      colleges = <Colleges>[];
      json['colleges'].forEach((v) {
        colleges!.add(Colleges.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (colleges != null) {
      data['colleges'] = colleges!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Colleges {
  int? id;
  String? name;
  String? shortName;
  String? description;
  String? bannerImage;
  String? photos;
  bool? isPublished;
  int? establishedYear;
  String? location;
  String? createdAt;
  String? updatedAt;

  Colleges(
      {this.id,
      this.name,
      this.shortName,
      this.description,
      this.bannerImage,
      this.photos,
      this.isPublished,
      this.establishedYear,
      this.location,
      this.createdAt,
      this.updatedAt});

  Colleges.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['short_name'];
    description = json['description'];
    bannerImage = json['banner_image'];
    photos = json['photos'];
    isPublished = json['is_published'];
    establishedYear = json['established_year'];
    location = json['location'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['short_name'] = shortName;
    data['description'] = description;
    data['banner_image'] = bannerImage;
    data['photos'] = photos;
    data['is_published'] = isPublished;
    data['established_year'] = establishedYear;
    data['location'] = location;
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
