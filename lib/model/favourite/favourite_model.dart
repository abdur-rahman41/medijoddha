class FavouriteModel {
  List<Favorites>? favorites;
  Pagination? pagination;

  FavouriteModel({this.favorites, this.pagination});

  FavouriteModel.fromJson(Map<String, dynamic> json) {
    if (json['favorites'] != null) {
      favorites = <Favorites>[];
      json['favorites'].forEach((v) {
        favorites!.add(Favorites.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (favorites != null) {
      data['favorites'] = favorites!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Favorites {
  int? id;
  int? userId;
  int? questionId;
  int? subjectId;
  String? courseId;
  String? chapterId;
  String? createdAt;
  String? updatedAt;
  Question? question;

  Favorites(
      {this.id,
      this.userId,
      this.questionId,
      this.subjectId,
      this.courseId,
      this.chapterId,
      this.createdAt,
      this.updatedAt,
      this.question});

  Favorites.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    questionId = json['question_id'];
    subjectId = json['subject_id'];
    courseId = json['course_id'];
    chapterId = json['chapter_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    question = json['question'] != null
        ? Question.fromJson(json['question'])
        : null;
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
    if (question != null) {
      data['question'] = question!.toJson();
    }
    return data;
  }
}

class Question {
  int? id;
  int? subjectId;
  int? chapterId;
  int? topicId;
  int? bookRefId;
  String? question;
  String? answer;
  String? des;
  bool? isDraft;
  bool? isPublished;
  String? image;
  String? questionImage;
  String? desImage;
  String? option1;
  String? option2;
  String? option3;
  String? option4;
  String? option5;
  String? option1Image;
  String? option2Image;
  String? option3Image;
  String? option4Image;
  String? option5Image;

  Question(
      {this.id,
      this.subjectId,
      this.chapterId,
      this.topicId,
      this.bookRefId,
      this.question,
      this.answer,
      this.des,
      this.isDraft,
      this.isPublished,
      this.image,
      this.questionImage,
      this.desImage,
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.option1Image,
      this.option2Image,
      this.option3Image,
      this.option4Image,
      this.option5Image});

  Question.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subjectId = json['subject_id'];
    chapterId = json['chapter_id'];
    topicId = json['topic_id'];
    bookRefId = json['book_ref_id'];
    question = json['question'];
    answer = json['answer'];
    des = json['des'];
    isDraft = json['is_draft'];
    isPublished = json['is_published'];
    image = json['image'];
    questionImage = json['question_image'];
    desImage = json['des_image'];
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    option1Image = json['option1_image'];
    option2Image = json['option2_image'];
    option3Image = json['option3_image'];
    option4Image = json['option4_image'];
    option5Image = json['option5_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['subject_id'] = subjectId;
    data['chapter_id'] = chapterId;
    data['topic_id'] = topicId;
    data['book_ref_id'] = bookRefId;
    data['question'] = question;
    data['answer'] = answer;
    data['des'] = des;
    data['is_draft'] = isDraft;
    data['is_published'] = isPublished;
    data['image'] = image;
    data['question_image'] = questionImage;
    data['des_image'] = desImage;
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
    data['option1_image'] = option1Image;
    data['option2_image'] = option2Image;
    data['option3_image'] = option3Image;
    data['option4_image'] = option4Image;
    data['option5_image'] = option5Image;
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
