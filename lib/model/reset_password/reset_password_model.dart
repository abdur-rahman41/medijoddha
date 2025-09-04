class ResetPasswordModel {
  int? userId;
  String? newPassword;

  ResetPasswordModel({this.userId, this.newPassword});

  ResetPasswordModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    newPassword = json['new_password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['new_password'] = newPassword;
    return data;
  }
}

class ResetPasswordResponse {
  String? message;

  ResetPasswordResponse({this.message});

  ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    return data;
  }
}

