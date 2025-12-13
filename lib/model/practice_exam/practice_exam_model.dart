class PracticeExamId{

  int? subjectId;
  int? chapterId;
  int? topicId;
  bool? isBoard;
  int? boardId;
  int? totalQuestion;

  PracticeExamId({this.subjectId, this.chapterId, this.topicId, this.isBoard, this.boardId, this.totalQuestion});

}

class PracticeExamModel {
  bool? success;
  int? count;
  List<Questions>? questions;

  PracticeExamModel({this.success, this.count, this.questions});

  PracticeExamModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['count'] = count;
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  int? id;
  int? subjectId;
  int? chapterId;
  int? topicId;
  String? question;
  String? answer;
  String? des;
  String? option1;
  String? option2;
  String? option3;
  String? option4;
  String? option5;
  String? questionImage;
  String? answerImage;
  String? desImage;
  String? option1Image;
  String? option2Image;
  String? option3Image;
  String? option4Image;
  String? option5Image;

  Questions(
      {this.id,
      this.subjectId,
      this.chapterId,
      this.topicId,
      this.question,
      this.answer,
      this.des,
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.questionImage,
      this.answerImage,
      this.desImage,
      this.option1Image,
      this.option2Image,
      this.option3Image,
      this.option4Image,
      this.option5Image});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subjectId = json['subject_id'];
    chapterId = json['chapter_id'];
    topicId = json['topic_id'];
    question = json['question'];
    answer = json['answer'];
    des = json['des'];
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    questionImage = json['question_image'];
    answerImage = json['answer_image'];
    desImage = json['des_image'];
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
    data['question'] = question;
    data['answer'] = answer;
    data['des'] = des;
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
    data['question_image'] = questionImage;
    data['answer_image'] = answerImage;
    data['des_image'] = desImage;
    data['option1_image'] = option1Image;
    data['option2_image'] = option2Image;
    data['option3_image'] = option3Image;
    data['option4_image'] = option4Image;
    data['option5_image'] = option5Image;
    return data;
  }
}
