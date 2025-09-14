class ExamMakerModel {
  int? userId;
  int? programId;
  int? courseId;
  int? subjectId;
  int? numberOfQuestions;
  String? questionTypes;
  int? timeDuration;

  ExamMakerModel({
    this.userId,
    this.programId,
    this.courseId,
    this.subjectId,
    this.numberOfQuestions,
    this.questionTypes,
    this.timeDuration,
  });

  ExamMakerModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    programId = json['program_id'];
    courseId = json['course_id'];
    subjectId = json['subject_id'];
    numberOfQuestions = json['number_of_questions'];
    questionTypes = json['question_types'];
    timeDuration = json['time_duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['program_id'] = programId;
    data['course_id'] = courseId;
    data['subject_id'] = subjectId;
    data['number_of_questions'] = numberOfQuestions;
    data['question_types'] = questionTypes;
    data['time_duration'] = timeDuration;
    return data;
  }
}

class ExamMakerResponse{

  String? message;

  ExamMakerResponse({this.message});

  factory ExamMakerResponse.fromJson(Map<String,dynamic> json){
    return ExamMakerResponse(message: json['message']);
  }
  
}
