import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/reference_book/reference_book_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ReferenceBookRepository {

  final _networkServiceApi = NetworkServiceApi();
  
  Future<ReferenceBookModel> fetchReferenceBook(int subjectId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.referenceBook}$subjectId');
      return ReferenceBookModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}