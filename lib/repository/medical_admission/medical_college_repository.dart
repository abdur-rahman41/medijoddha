import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/medical_admission/medical_college_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class MedicalCollegeRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<MedicalCollegeModel> fetchMedicalCollege(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.medicalCollege}$pageNo&limit=${ConstantData.limit}');
      return MedicalCollegeModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}