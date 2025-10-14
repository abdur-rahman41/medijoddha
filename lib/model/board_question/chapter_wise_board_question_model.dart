class ChapterWiseBoardQuestionModel {
  List<Data>? data;

  ChapterWiseBoardQuestionModel({this.data});

  ChapterWiseBoardQuestionModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  int? boardId;
  int? questionId;
  int? year;
  String? boardName;
  String? questionText;
  String? answer;
  String? questionDescription;
  dynamic option1;
  dynamic option2;
  dynamic option3;
  dynamic option4;
  dynamic option5;
  dynamic questionImage;
  dynamic subjectName;
  dynamic subjectTitle;
  dynamic chapterName;
  dynamic chapterTitle;

  Data(
      {this.id,
      this.boardId,
      this.questionId,
      this.year,
      this.boardName,
      this.questionText,
      this.answer,
      this.questionDescription,
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.questionImage,
      this.subjectName,
      this.subjectTitle,
      this.chapterName,
      this.chapterTitle});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    boardId = json['board_id'];
    questionId = json['question_id'];
    year = json['year'];
    boardName = json['board_name'];
    questionText = json['question_text'];
    answer = json['answer'];
    questionDescription = json['question_description'];
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    questionImage = json['question_image'];
    subjectName = json['subject_name'];
    subjectTitle = json['subject_title'];
    chapterName = json['chapter_name'];
    chapterTitle = json['chapter_title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['board_id'] = boardId;
    data['question_id'] = questionId;
    data['year'] = year;
    data['board_name'] = boardName;
    data['question_text'] = questionText;
    data['answer'] = answer;
    data['question_description'] = questionDescription;
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
    data['question_image'] = questionImage;
    data['subject_name'] = subjectName;
    data['subject_title'] = subjectTitle;
    data['chapter_name'] = chapterName;
    data['chapter_title'] = chapterTitle;
    return data;
  }
}
