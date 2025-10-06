import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/chapter/chapter_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ChapterQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ChapterQuestionModel> fetchQuestions(int subjectId,int chapterId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.chapterQuestion}$subjectId/chapter/$chapterId');
      return ChapterQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
  
}