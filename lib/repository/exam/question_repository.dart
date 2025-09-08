import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/exam/question_model.dart';

class QuestionRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<QuestionModel> fetchQuestion(String url) async{
    try{
      var response = await _networkServiceApi.getApi(url);
      return QuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}