import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/double_clear_question/doubt_clear_question_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class DoubtQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<DoubtQuestionModel> fetchDoubtQuestion(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.doubtQuestion}$pageNo&limit=${ConstantData.limit}');
      return DoubtQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}