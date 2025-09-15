import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/double_clear_question/doubt_question_answer_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class DoubtQuestionAnswerRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<DoubtQuestionAnswerModel> fetchAnswer(int questionId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.doubtAnswer}$questionId');
      return DoubtQuestionAnswerModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}