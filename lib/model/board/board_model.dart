class BoardModel {
  List<Boards>? boards;

  BoardModel({this.boards});

  BoardModel.fromJson(Map<String, dynamic> json) {
    if (json['boards'] != null) {
      boards = <Boards>[];
      json['boards'].forEach((v) {
        boards!.add(Boards.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (boards != null) {
      data['boards'] = boards!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Boards {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  Boards({this.id, this.name, this.createdAt, this.updatedAt});

  Boards.fromJson(Map<String, dynamic> json) {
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
