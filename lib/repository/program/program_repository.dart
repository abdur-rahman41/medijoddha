import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/program/program_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ProgramRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ProgramModel> fetchProgram(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.allProgram}$pageNo&limit=10');
      return ProgramModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}