class LiveExamResultModel {
  List<LiveTests>? liveTests;

  LiveExamResultModel({this.liveTests});

  LiveExamResultModel.fromJson(Map<String, dynamic> json) {
    if (json['live_tests'] != null) {
      liveTests = <LiveTests>[];
      json['live_tests'].forEach((v) {
        liveTests!.add(LiveTests.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (liveTests != null) {
      data['live_tests'] = liveTests!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LiveTests {
  int? id;
  int? userId;
  int? testId;
  dynamic marks;
  int? timeDuration;
  int? rightAnswer;
  int? wrongAnswer;
  int? skipped;
  String? createdAt;
  String? updatedAt;

  LiveTests(
      {this.id,
      this.userId,
      this.testId,
      this.marks,
      this.timeDuration,
      this.rightAnswer,
      this.wrongAnswer,
      this.skipped,
      this.createdAt,
      this.updatedAt});

  LiveTests.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    testId = json['test_id'];
    marks = json['marks'];
    timeDuration = json['time_duration'];
    rightAnswer = json['right_answer'];
    wrongAnswer = json['wrong_answer'];
    skipped = json['skipped'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
