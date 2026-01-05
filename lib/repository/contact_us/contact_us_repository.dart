import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/contact_us/contact_us_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ContactUsRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ContactUsModel> fetchContactUs(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.contactUs}$pageNo&limit=${ConstantData.limit}');
      return ContactUsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

}