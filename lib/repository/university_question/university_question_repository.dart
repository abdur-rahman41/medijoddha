import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/university_question/university_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class UniversityQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();
  
  Future<UniversityQuestionModel> fetchQuestions(int universityId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.universityQuestion}$universityId');
      return UniversityQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}