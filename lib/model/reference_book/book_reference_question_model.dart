class BookReferenceQuestionModel {
  List<Questions>? questions;
  Pagination? pagination;

  BookReferenceQuestionModel({this.questions, this.pagination});

  BookReferenceQuestionModel.fromJson(Map<String, dynamic> json) {
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Questions {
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
  dynamic image;
  dynamic option1;
  dynamic option2;
  dynamic option3;
  dynamic option4;
  dynamic option5;
  String? createdAt;
  String? updatedAt;

  Questions(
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
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.createdAt,
      this.updatedAt});

  Questions.fromJson(Map<String, dynamic> json) {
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
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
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
