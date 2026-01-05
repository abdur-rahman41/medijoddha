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

class ExamMakerResponse {
	String? message;
	Exam? exam;

	ExamMakerResponse({this.message, this.exam});

	ExamMakerResponse.fromJson(Map<String, dynamic> json) {
		message = json['message'];
		exam = json['exam'] != null ? Exam.fromJson(json['exam']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = <String, dynamic>{};
		data['message'] = message;
		if (exam != null) {
      data['exam'] = exam!.toJson();
    }
		return data;
	}
}

class Exam {
	int? id;
	int? userId;
	int? programId;
	int? courseId;
	int? subjectId;
	int? numberOfQuestions;
	List<ExamQuestions>? examQuestions;
	String? questionTypes;
	int? timeDuration;
	GivenAnswers? givenAnswers;
	int? rightAnswer;
	int? wrongAnswer;
	int? skipped;
	String? updatedAt;
	String? createdAt;

	Exam({this.id, this.userId, this.programId, this.courseId, this.subjectId, this.numberOfQuestions, this.examQuestions, this.questionTypes, this.timeDuration, this.givenAnswers, this.rightAnswer, this.wrongAnswer, this.skipped, this.updatedAt, this.createdAt});

	Exam.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		userId = json['user_id'];
		programId = json['program_id'];
		courseId = json['course_id'];
		subjectId = json['subject_id'];
		numberOfQuestions = json['number_of_questions'];
		if (json['questions'] != null) {
			examQuestions = <ExamQuestions>[];
			json['questions'].forEach((v) { examQuestions!.add(ExamQuestions.fromJson(v)); });
		}
		questionTypes = json['question_types'];
		timeDuration = json['time_duration'];
		givenAnswers = json['given_answers'] != null ? GivenAnswers.fromJson(json['given_answers']) : null;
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
		data['program_id'] = programId;
		data['course_id'] = courseId;
		data['subject_id'] = subjectId;
		data['number_of_questions'] = numberOfQuestions;
		if (examQuestions != null) {
      data['questions'] = examQuestions!.map((v) => v.toJson()).toList();
    }
		data['question_types'] = questionTypes;
		data['time_duration'] = timeDuration;
		if (givenAnswers != null) {
      data['given_answers'] = givenAnswers!.toJson();
    }
		data['right_answer'] = rightAnswer;
		data['wrong_answer'] = wrongAnswer;
		data['skipped'] = skipped;
		data['updated_at'] = updatedAt;
		data['created_at'] = createdAt;
		return data;
	}
}

class ExamQuestions {
	int? id;
	String? question;
	String? option1;
	String? option2;
	String? option3;
	String? option4;
	String? option5;
	String? image;
	String? answer;

	ExamQuestions({this.id, this.question, this.option1, this.option2, this.option3, this.option4, this.option5, this.image, this.answer});

	ExamQuestions.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		question = json['question'];
		option1 = json['option1'];
		option2 = json['option2'];
		option3 = json['option3'];
		option4 = json['option4'];
		option5 = json['option5'];
		image = json['image'];
		answer = json['answer'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = <String, dynamic>{};
		data['id'] = id;
		data['question'] = question;
		data['option1'] = option1;
		data['option2'] = option2;
		data['option3'] = option3;
		data['option4'] = option4;
		data['option5'] = option5;
		data['image'] = image;
		data['answer'] = answer;
		return data;
	}
}

class GivenAnswers {


	GivenAnswers();

	GivenAnswers.fromJson(Map<String, dynamic> json);

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = <String, dynamic>{};
		return data;
	}
  
}
