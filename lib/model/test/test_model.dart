class TestModel {

  List<TestQuestions>? questions;

  TestModel({this.questions});

}

class TestQuestions {

  int? id;
  String? question;
  dynamic questionImage;
  String? answer;
  dynamic answerImage;
  String? des;
  dynamic desImage;
  dynamic image;
  dynamic option1;
  dynamic option2;
  dynamic option3;
  dynamic option4;
  dynamic option5;
  dynamic option1Image;
  dynamic option2Image;
  dynamic option3Image;
  dynamic option4Image;
  dynamic option5Image;

  TestQuestions({
    this.id,
    this.question,
    this.questionImage,
    this.answer,
    this.answerImage,
    this.des,
    this.desImage,
    this.image,
    this.option1,
    this.option2,
    this.option3,
    this.option4,
    this.option5,
    this.option1Image,
    this.option2Image,
    this.option3Image,
    this.option4Image,
    this.option5Image,
  });

  TestQuestions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    questionImage = json['question_image'];
    answer = json['answer'];
    answerImage = json['answer_image'];
    des = json['des'];
    desImage = json['des_image'];
    image = json['image'];
    option1 = json['option1'];
    option2 = json['option2'];
    option3 = json['option3'];
    option4 = json['option4'];
    option5 = json['option5'];
    option1Image = json['option1_image'];
    option2Image = json['option2_image'];
    option3Image = json['option3_image'];
    option4Image = json['option4_image'];
    option5Image = json['option5_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['question'] = question;
    data['question_image'] = questionImage;
    data['answer'] = answer;
    data['answer_image'] = answerImage;
    data['des'] = des;
    data['des_image'] = desImage;
    data['image'] = image;
    data['option1'] = option1;
    data['option2'] = option2;
    data['option3'] = option3;
    data['option4'] = option4;
    data['option5'] = option5;
    data['option1_image'] = option1Image;
    data['option2_image'] = option2Image;
    data['option3_image'] = option3Image;
    data['option4_image'] = option4Image;
    data['option5_image'] = option5Image;
    return data;
  }
}