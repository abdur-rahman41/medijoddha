import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/model_test/model_test_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ModelTestQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ModelTestQuestionModel> fetchModelTestQuestion(int modelTestId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.modelTestQuestions}$modelTestId/questions');
      return ModelTestQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}