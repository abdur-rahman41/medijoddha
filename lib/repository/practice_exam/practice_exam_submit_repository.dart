import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_submit_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class PracticeExamSubmitRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<PracticeExamSubmitResponse> submitPracticeExam(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.submitPracticeExam, data);
      return PracticeExamSubmitResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}