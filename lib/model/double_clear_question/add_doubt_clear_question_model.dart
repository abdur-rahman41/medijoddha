import 'dart:io';

class AddDoubtClearQuestionModel {

  final String name;
  final String question;
  final File? image;
  final String programId;
  final String userId;

  AddDoubtClearQuestionModel({
    required this.name,
    required this.question,
    required this.programId,
    required this.userId,
    this.image,
  });

  Map<String,String> toJson(){
    return <String,String>{
      'name' : name,
      'question' : question,
      'programId' : programId,
      'userId' : userId,
    };
  }

  Map<String,File?> fileJson(){
    return <String,File?>{
      'image' : image,
    };
  }
  
}