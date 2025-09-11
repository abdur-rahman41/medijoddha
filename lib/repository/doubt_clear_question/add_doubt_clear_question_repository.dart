import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/double_clear_question/add_doubt_clear_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AddDoubtClearQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<void> addDoubtQuestion(AddDoubtClearQuestionModel addDoubtClearQuestionModel) async{
    try{
      await _networkServiceApi.formApi(ApiEndpoints.doubtClearQuestion, 'POST', addDoubtClearQuestionModel.toJson(), addDoubtClearQuestionModel.fileJson());
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}