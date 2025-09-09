import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/school_college_question/school_college_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class SchoolCollegeQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SchoolCollegeQuestionModel> fetchQuestions(int schoolCollegeId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.schoolCollegeQuestion}$schoolCollegeId');
      return SchoolCollegeQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}