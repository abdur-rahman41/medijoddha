import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/subject_chapter_topic_question/subject_chapter_topic_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class SubjectChapterTopicQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SubjectChapterTopicQuestionModel> fetchQuestions(int subjectId,int chapterId,int topicId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.subjectChpaterTopicQuestion}$subjectId/chapter/$chapterId/topic/$topicId');
      return SubjectChapterTopicQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}