class AddToFavouriteModel {
  int? userId;
  int? questionId;
  int? subjectId;
  int? courseId;
  int? chapterId;

  AddToFavouriteModel(
      {this.userId,
      this.questionId,
      this.subjectId,
      this.courseId,
      this.chapterId});

  AddToFavouriteModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    questionId = json['question_id'];
    subjectId = json['subject_id'];
    courseId = json['course_id'];
    chapterId = json['chapter_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['question_id'] = questionId;
    data['subject_id'] = subjectId;
    data['course_id'] = courseId;
    data['chapter_id'] = chapterId;
    return data;
  }
}

class AddToFavouriteResponse {
  String? message;
  Favorite? favorite;

  AddToFavouriteResponse({this.message, this.favorite});

  AddToFavouriteResponse.fromJson(Map<String, dynamic> json) {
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
  int? courseId;
  int? chapterId;
  String? updatedAt;
  String? createdAt;

  Favorite(
      {this.id,
      this.userId,
      this.questionId,
      this.subjectId,
      this.courseId,
      this.chapterId,
      this.updatedAt,
      this.createdAt});

  Favorite.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    questionId = json['question_id'];
    subjectId = json['subject_id'];
    courseId = json['course_id'];
    chapterId = json['chapter_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['question_id'] = questionId;
    data['subject_id'] = subjectId;
    data['course_id'] = courseId;
    data['chapter_id'] = chapterId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    return data;
  }
}
