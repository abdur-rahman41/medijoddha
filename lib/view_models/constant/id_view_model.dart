import 'package:flutter/material.dart';

class IdViewModel extends ChangeNotifier{
  
  int? boardId;
  int? courseId;
  int? topicsId;
  int? subjectId;
  int? programId;
  int? chapterId;
  int? freeSectionIndex;
  bool isLectureMode = false;

  void printId(){
    debugPrint('boardId : $boardId');
    debugPrint('courseId : $courseId');
    debugPrint('topicId : $topicsId');
    debugPrint('subjectId : $subjectId');
    debugPrint('programId : $programId');
    debugPrint('chapterId : $chapterId');
  }
  
}