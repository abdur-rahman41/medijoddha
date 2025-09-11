class ModelTestsModel {
  List<ModelTests>? modelTests;
  Pagination? pagination;

  ModelTestsModel({this.modelTests, this.pagination});

  ModelTestsModel.fromJson(Map<String, dynamic> json) {
    if (json['model_tests'] != null) {
      modelTests = <ModelTests>[];
      json['model_tests'].forEach((v) {
        modelTests!.add(ModelTests.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (modelTests != null) {
      data['model_tests'] = modelTests!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class ModelTests {
  int? id;
  String? title;
  int? isPublished;
  int? typeId;
  String? typeName;
  int? year;
  int? isArchived;
  int? subjectId;
  String? createdAt;
  String? updatedAt;

  ModelTests(
      {this.id,
      this.title,
      this.isPublished,
      this.typeId,
      this.typeName,
      this.year,
      this.isArchived,
      this.subjectId,
      this.createdAt,
      this.updatedAt});

  ModelTests.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    isPublished = json['is_published'];
    typeId = json['type_id'];
    typeName = json['type_name'];
    year = json['year'];
    isArchived = json['is_archived'];
    subjectId = json['subject_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['is_published'] = isPublished;
    data['type_id'] = typeId;
    data['type_name'] = typeName;
    data['year'] = year;
    data['is_archived'] = isArchived;
    data['subject_id'] = subjectId;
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
