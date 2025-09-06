class SendOtpModel {

  final String mobileNumber;

  SendOtpModel({
    required this.mobileNumber,
  });

  Map<String,dynamic> toJson(){
    return <String,dynamic>{
      'mobile_number' : mobileNumber,
    };
  }

}

class SendOtpResponse{

  String? message;

  SendOtpResponse({
    this.message,
  });

  factory SendOtpResponse.fromJson(Map<String,dynamic> json){
    return SendOtpResponse(
      message: json['message'],
    );
  }
}