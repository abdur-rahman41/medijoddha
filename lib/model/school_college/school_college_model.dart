class SchoolCollegeModel {
  List<SchoolColleges>? schoolColleges;

  SchoolCollegeModel({this.schoolColleges});

  SchoolCollegeModel.fromJson(Map<String, dynamic> json) {
    if (json['schoolColleges'] != null) {
      schoolColleges = <SchoolColleges>[];
      json['schoolColleges'].forEach((v) {
        schoolColleges!.add(SchoolColleges.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (schoolColleges != null) {
      data['schoolColleges'] =
          schoolColleges!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SchoolColleges {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  SchoolColleges({this.id, this.name, this.createdAt, this.updatedAt});

  SchoolColleges.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
