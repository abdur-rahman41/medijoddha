import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/board_question/chapter_wise_board_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ChapterWiseBoardQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ChapterWiseBoardQuestionModel> fetchQuestions(int subjectId,int chapterId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.chapterWiseBoardQuestion}$subjectId/chapter/$chapterId');
      return ChapterWiseBoardQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}