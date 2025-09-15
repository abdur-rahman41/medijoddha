class DoubtQuestionAnswerModel {
  List<Answers>? answers;

  DoubtQuestionAnswerModel({this.answers});

  DoubtQuestionAnswerModel.fromJson(Map<String, dynamic> json) {
    if (json['answers'] != null) {
      answers = <Answers>[];
      json['answers'].forEach((v) {
        answers!.add(Answers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (answers != null) {
      data['answers'] = answers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Answers {
  int? id;
  int? doubtClearQuestionId;
  int? userId;
  dynamic teacherId;
  String? answer;
  dynamic image;
  String? createdAt;
  String? updatedAt;

  Answers(
      {this.id,
      this.doubtClearQuestionId,
      this.userId,
      this.teacherId,
      this.answer,
      this.image,
      this.createdAt,
      this.updatedAt});

  Answers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    doubtClearQuestionId = json['doubtClearQuestionId'];
    userId = json['userId'];
    teacherId = json['teacherId'];
    answer = json['answer'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['doubtClearQuestionId'] = doubtClearQuestionId;
    data['userId'] = userId;
    data['teacherId'] = teacherId;
    data['answer'] = answer;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
