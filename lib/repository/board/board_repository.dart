import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/board/board_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class BoardRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<BoardModel> fetchBoards() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.board);
      return BoardModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}