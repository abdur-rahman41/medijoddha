class MnemonicsModel {
  List<Mnemonics>? mnemonics;

  MnemonicsModel({this.mnemonics});

  MnemonicsModel.fromJson(Map<String, dynamic> json) {
    if (json['mnemonics'] != null) {
      mnemonics = <Mnemonics>[];
      json['mnemonics'].forEach((v) {
        mnemonics!.add(Mnemonics.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (mnemonics != null) {
      data['mnemonics'] = mnemonics!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Mnemonics {
  int? id;
  int? subjectId;
  int? chapterId;
  int? topicId;
  String? description;
  int? isPublished;
  dynamic image;
  String? createdAt;
  String? updatedAt;

  Mnemonics(
      {this.id,
      this.subjectId,
      this.chapterId,
      this.topicId,
      this.description,
      this.isPublished,
      this.image,
      this.createdAt,
      this.updatedAt});

  Mnemonics.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subjectId = json['subject_id'];
    chapterId = json['chapter_id'];
    topicId = json['topic_id'];
    description = json['description'];
    isPublished = json['is_published'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['subject_id'] = subjectId;
    data['chapter_id'] = chapterId;
    data['topic_id'] = topicId;
    data['description'] = description;
    data['is_published'] = isPublished;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
