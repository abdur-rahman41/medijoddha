import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/mnemonics/mnemonics_model.dart';

class MnemonicsRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<MnemonicsModel> fetchMnemonics(String url,int id) async{
    try{
      var response = await _networkServiceApi.getApi('$url$id');
      return MnemonicsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
  
}