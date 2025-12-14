class ToggleFavouriteModel {

  int? userId;
  int? questionId;
  int? subjectId;

  ToggleFavouriteModel(
      {this.userId,
      this.questionId,
      this.subjectId
    });

  ToggleFavouriteModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    questionId = json['question_id'];
    subjectId = json['subject_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['question_id'] = questionId;
    data['subject_id'] = subjectId;
    return data;
  }
}

class ToggleFavouriteResponse {
  String? message;
  Favorite? favorite;

  ToggleFavouriteResponse({this.message, this.favorite});

  ToggleFavouriteResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    favorite = json['favorite'] != null
        ? Favorite.fromJson(json['favorite'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (favorite != null) {
      data['favorite'] = favorite!.toJson();
    }
    return data;
  }
}

class Favorite {
  int? id;
  int? userId;
  int? questionId;
  int? subjectId;
  dynamic courseId;
  dynamic chapterId;
  String? createdAt;
  String? updatedAt;

  Favorite(
      {this.id,
      this.userId,
      this.questionId,
      this.subjectId,
      this.courseId,
      this.chapterId,
      this.createdAt,
      this.updatedAt});

  Favorite.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    questionId = json['question_id'];
    subjectId = json['subject_id'];
    courseId = json['course_id'];
    chapterId = json['chapter_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['question_id'] = questionId;
    data['subject_id'] = subjectId;
    data['course_id'] = courseId;
    data['chapter_id'] = chapterId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
