import 'dart:io';

class QuestionReportModel {

  final String questionId;
  final String subjectId;
  final  String courseId;
  //String? chapterId;
  final String reportedBy;
  final String report;
  final File? image;

  QuestionReportModel({required this.questionId, required this.subjectId, required this.courseId, required this.reportedBy, required this.report, this.image});

  Map<String,String> toJson(){
    return <String,String>{
      'question_id' : questionId,
      'subject_id' : subjectId,
      'course_id' : courseId,
      'reported_by' : reportedBy,
      'report' : report,
    };
  }

  Map<String,File?> fileJson(){
    return <String,File?>{
      'image' : image,
    };
  }

}

class QuestionReportResponse{
  
  final String? message;
  QuestionReportResponse({this.message});

  factory QuestionReportResponse.fromJson(Map<String,dynamic> json){
    return QuestionReportResponse(
      message : json['message'],
    );
  }

}