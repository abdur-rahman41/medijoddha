class VerifyOtpModel {
  String? mobileNumber;
  String? otp;

  VerifyOtpModel({this.mobileNumber, this.otp});

  VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    mobileNumber = json['mobile_number'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mobile_number'] = mobileNumber;
    data['otp'] = otp;
    return data;
  }
}

class VerifyOtpResponse {
  String? message;
  int? userId;

  VerifyOtpResponse({this.message, this.userId});

  VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['user_id'] = userId;
    return data;
  }
}

