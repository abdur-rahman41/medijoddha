class ModelTestQuestionModel {
  List<Questions>? questions;

  ModelTestQuestionModel({this.questions});

  ModelTestQuestionModel.fromJson(Map<String, dynamic> json) {
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  int? id;
  int? modelTestId;
  int? questionId;
  int? order;
  String? marks;
  int? timeSeconds;
  String? negativeMarkingPercent;
  String? questionText;
  String? answer;
  dynamic option1;
  dynamic option2;
  dynamic option3;
  dynamic option4;
  dynamic option5;
  dynamic questionImage;
  String? subjectName;
  String? chapterName;
  String? chapterTitle;

  Questions(
      {this.id,
      this.modelTestId,
      this.questionId,
      this.order,
      this.marks,
      this.timeSeconds,
      this.negativeMarkingPercent,
      this.questionText,
      this.answer,
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.questionImage,
      this.subjectName,
      this.chapterName,
      this.chapterTitle});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    modelTestId = json['model_test_id'];
    questionId = json['question_id'];
    order = json['order'];
    marks = json['marks'];
    timeSeconds = json['time_seconds'];
    negativeMarkingPercent = json['negative_marking_percent'];
    questionText = json['question_text'];
    answer = json['answer'];
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    questionImage = json['question_image'];
    subjectName = json['subject_name'];
    chapterName = json['chapter_name'];
    chapterTitle = json['chapter_title'];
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
    data['question_text'] = questionText;
    data['answer'] = answer;
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
    data['question_image'] = questionImage;
    data['subject_name'] = subjectName;
    data['chapter_name'] = chapterName;
    data['chapter_title'] = chapterTitle;
    return data;
  }
}
