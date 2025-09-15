import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/medical_admission/medical_admission_process_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class MedicalAdmissionProcessRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<MedicalAdmissionProcessModel> fetchMedicalAdmissionProcess(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.medicalAdmissionProcess}$pageNo&limit=${ConstantData.limit}');
      return MedicalAdmissionProcessModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}