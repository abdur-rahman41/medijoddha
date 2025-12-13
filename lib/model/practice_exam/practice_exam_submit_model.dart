class PracticeExamSubmitModel {

  int? userId;
  int? subjectId;
  int? chapterId;
  int? topicId;
  bool? isBoard;
  int? totalTimeTaken;
  List<QuestionAnswers>? questionAnswers;

  PracticeExamSubmitModel(
      {this.userId,
      this.subjectId,
      this.chapterId,
      this.topicId,
      this.isBoard,
      this.totalTimeTaken,
      this.questionAnswers});

  PracticeExamSubmitModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    subjectId = json['subject_id'];
    chapterId = json['chapter_id'];
    topicId = json['topic_id'];
    isBoard = json['is_board'];
    totalTimeTaken = json['total_time_taken'];
    if (json['question_answers'] != null) {
      questionAnswers = <QuestionAnswers>[];
      json['question_answers'].forEach((v) {
        questionAnswers!.add(QuestionAnswers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['subject_id'] = subjectId;
    data['chapter_id'] = chapterId;
    data['topic_id'] = topicId;
    data['is_board'] = isBoard;
    data['total_time_taken'] = totalTimeTaken;
    if (questionAnswers != null) {
      data['question_answers'] =
          questionAnswers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PracticeExamSubmitId{
  
  int? userId;
  int? subjectId;
  int? chapterId;
  int? topicId;
  bool? isBoard;
  int? totalTimeTaken;

  PracticeExamSubmitId({this.userId, this.subjectId, this.chapterId, this.topicId, this.isBoard, this.totalTimeTaken});

}

class QuestionAnswers {
  int? questionId;
  String? userAnswer;
  String? correctAnswer;
  bool? isCorrect;

  QuestionAnswers(
      {this.questionId, this.userAnswer, this.correctAnswer, this.isCorrect});

  QuestionAnswers.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    userAnswer = json['user_answer'];
    correctAnswer = json['correct_answer'];
    isCorrect = json['is_correct'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['user_answer'] = userAnswer;
    data['correct_answer'] = correctAnswer;
    data['is_correct'] = isCorrect;
    return data;
  }
}

class PracticeExamSubmitResponse {
  bool? success;
  String? message;
  Data? data;

  PracticeExamSubmitResponse({this.success, this.message, this.data});

  PracticeExamSubmitResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  int? subjectId;
  int? chapterId;
  int? topicId;
  bool? isBoard;
  int? totalTimeTaken;
  List<QuestionAnswer>? questionAnswer;
  int? numOfCorrect;
  int? numOfAttempt;
  int? numOfWrong;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.id,
      this.userId,
      this.subjectId,
      this.chapterId,
      this.topicId,
      this.isBoard,
      this.totalTimeTaken,
      this.questionAnswer,
      this.numOfCorrect,
      this.numOfAttempt,
      this.numOfWrong,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    subjectId = json['subject_id'];
    chapterId = json['chapter_id'];
    topicId = json['topic_id'];
    isBoard = json['is_board'];
    totalTimeTaken = json['total_time_taken'];
    if (json['question_answers'] != null) {
      questionAnswer = <QuestionAnswer>[];
      json['question_answers'].forEach((v) {
        questionAnswer!.add(QuestionAnswer.fromJson(v));
      });
    }
    numOfCorrect = json['num_of_correct'];
    numOfAttempt = json['num_of_attempt'];
    numOfWrong = json['num_of_wrong'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['subject_id'] = subjectId;
    data['chapter_id'] = chapterId;
    data['topic_id'] = topicId;
    data['is_board'] = isBoard;
    data['total_time_taken'] = totalTimeTaken;
    if (questionAnswer != null) {
      data['question_answers'] =
          questionAnswer!.map((v) => v.toJson()).toList();
    }
    data['num_of_correct'] = numOfCorrect;
    data['num_of_attempt'] = numOfAttempt;
    data['num_of_wrong'] = numOfWrong;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    return data;
  }
}

class QuestionAnswer {
  int? questionId;
  String? userAnswer;
  String? correctAnswer;
  bool? isCorrect;

  QuestionAnswer(
      {this.questionId, this.userAnswer, this.correctAnswer, this.isCorrect});

  QuestionAnswer.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    userAnswer = json['user_answer'];
    correctAnswer = json['correct_answer'];
    isCorrect = json['is_correct'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['user_answer'] = userAnswer;
    data['correct_answer'] = correctAnswer;
    data['is_correct'] = isCorrect;
    return data;
  }
}

