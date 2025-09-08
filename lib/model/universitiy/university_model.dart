class UniversityModel {
  List<Universities>? universities;

  UniversityModel({this.universities});

  UniversityModel.fromJson(Map<String, dynamic> json) {
    if (json['universities'] != null) {
      universities = <Universities>[];
      json['universities'].forEach((v) {
        universities!.add(Universities.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (universities != null) {
      data['universities'] = universities!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Universities {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  Universities({this.id, this.name, this.createdAt, this.updatedAt});

  Universities.fromJson(Map<String, dynamic> json) {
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
