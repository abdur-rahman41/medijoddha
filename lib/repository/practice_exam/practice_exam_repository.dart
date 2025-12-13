import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class PracticeExamRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<PracticeExamModel> fetchPracticeQuestion(PracticeExamId practiceExamId) async{
    try{
      String url = '';
      if(practiceExamId.topicId != null){
        url = '${ApiEndpoints.practiceExam}subject_id=${practiceExamId.subjectId}&chapter_id=${practiceExamId.chapterId}&topic_id=${practiceExamId.topicId}&total=${practiceExamId.totalQuestion}';
      }else if(practiceExamId.isBoard != null && practiceExamId.isBoard == true){
        url = '${ApiEndpoints.practiceExam}subject_id=${practiceExamId.subjectId}&chapter_id=${practiceExamId.chapterId}&topic_id=${practiceExamId.topicId}&is_board=1&board_id=${practiceExamId.boardId}&total=${practiceExamId.totalQuestion}';
      }else{
        url = '${ApiEndpoints.practiceExam}subject_id=${practiceExamId.subjectId}&chapter_id=${practiceExamId.chapterId}&total=${practiceExamId.totalQuestion}';
      }
      var response = await _networkServiceApi.getApi(url);
      return PracticeExamModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}