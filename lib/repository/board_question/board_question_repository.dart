import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/board_question/board_question_model.dart';

class BoardQuestionRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<BoardQuestionModel> fetchQuestion(String url) async{
    try{
      var response = await _networkServiceApi.getApi(url);
      return BoardQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}