class FlashCardQuestionModel {
  List<Flashcards>? flashcards;

  FlashCardQuestionModel({this.flashcards});

  FlashCardQuestionModel.fromJson(Map<String, dynamic> json) {
    if (json['flashcards'] != null) {
      flashcards = <Flashcards>[];
      json['flashcards'].forEach((v) {
        flashcards!.add(Flashcards.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (flashcards != null) {
      data['flashcards'] = flashcards!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Flashcards {
  int? id;
  int? modelTestId;
  int? questionId;
  int? order;
  String? marks;
  int? timeSeconds;
  String? negativeMarkingPercent;
  String? createdAt;
  String? updatedAt;
  String? testTitle;
  int? testYear;
  int? testSubjectId;
  int? courseId;
  int? topicId;

  Flashcards(
      {this.id,
      this.modelTestId,
      this.questionId,
      this.order,
      this.marks,
      this.timeSeconds,
      this.negativeMarkingPercent,
      this.createdAt,
      this.updatedAt,
      this.testTitle,
      this.testYear,
      this.testSubjectId,
      this.courseId,
      this.topicId});

  Flashcards.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    modelTestId = json['model_test_id'];
    questionId = json['question_id'];
    order = json['order'];
    marks = json['marks'];
    timeSeconds = json['time_seconds'];
    negativeMarkingPercent = json['negative_marking_percent'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    testTitle = json['test_title'];
    testYear = json['test_year'];
    testSubjectId = json['test_subject_id'];
    courseId = json['course_id'];
    topicId = json['topic_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['model_test_id'] = modelTestId;
    data['question_id'] = questionId;
    data['order'] = order;
    data['marks'] = marks;
    data['time_seconds'] = timeSeconds;
    data['negative_marking_percent'] = negativeMarkingPercent;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['test_title'] = testTitle;
    data['test_year'] = testYear;
    data['test_subject_id'] = testSubjectId;
    data['course_id'] = courseId;
    data['topic_id'] = topicId;
    return data;
  }
}
