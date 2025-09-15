import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/medical_admission/medical_notice_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class MedicalNoticeRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<MedicalNoticeModel> fetchNotice(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.medicalNotice}&limit=${ConstantData.limit}');
      return MedicalNoticeModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}