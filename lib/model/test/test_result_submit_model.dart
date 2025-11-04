class TestResultSubmitModel {
  int? userId;
  int? testId;
  dynamic marks;
  int? timeDuration;
  int? rightAnswer;
  int? wrongAnswer;
  int? skipped;

  TestResultSubmitModel(
      {this.userId,
      this.testId,
      this.marks,
      this.timeDuration,
      this.rightAnswer,
      this.wrongAnswer,
      this.skipped});

  TestResultSubmitModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    testId = json['test_id'];
    marks = json['marks'];
    timeDuration = json['time_duration'];
    rightAnswer = json['right_answer'];
    wrongAnswer = json['wrong_answer'];
    skipped = json['skipped'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['test_id'] = testId;
    data['marks'] = marks;
    data['time_duration'] = timeDuration;
    data['right_answer'] = rightAnswer;
    data['wrong_answer'] = wrongAnswer;
    data['skipped'] = skipped;
    return data;
  }
}

class TestResultResponse {
  String? message;
  Record? record;

  TestResultResponse({this.message, this.record});

  TestResultResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    record =
        json['record'] != null ? Record.fromJson(json['record']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (record != null) {
      data['record'] = record!.toJson();
    }
    return data;
  }
}

class Record {
  int? id;
  int? userId;
  int? testId;
  dynamic marks;
  int? timeDuration;
  int? rightAnswer;
  int? wrongAnswer;
  int? skipped;
  String? updatedAt;
  String? createdAt;

  Record(
      {this.id,
      this.userId,
      this.testId,
      this.marks,
      this.timeDuration,
      this.rightAnswer,
      this.wrongAnswer,
      this.skipped,
      this.updatedAt,
      this.createdAt});

  Record.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    testId = json['test_id'];
    marks = json['marks'];
    timeDuration = json['time_duration'];
    rightAnswer = json['right_answer'];
    wrongAnswer = json['wrong_answer'];
    skipped = json['skipped'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['test_id'] = testId;
    data['marks'] = marks;
    data['time_duration'] = timeDuration;
    data['right_answer'] = rightAnswer;
    data['wrong_answer'] = wrongAnswer;
    data['skipped'] = skipped;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    return data;
  }
}

