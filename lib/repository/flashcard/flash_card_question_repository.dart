import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/flashcard/flash_card_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class FlashCardQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<FlashCardQuestionModel> fetchFlashCardQuestions({required int subjectId, required int courseId, required int topicId, required int chapterId}) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.flashCardQuestion}$subjectId&course_id=$courseId&topic_id=$topicId&chapter_id=$chapterId');
      return FlashCardQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}