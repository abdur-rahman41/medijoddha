class StudentSignUpModel {
  String? fullName;
  String? mobileNumber;
  String? password;

  StudentSignUpModel({this.fullName, this.mobileNumber, this.password});

  StudentSignUpModel.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    mobileNumber = json['mobile_number'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['full_name'] = fullName;
    data['mobile_number'] = mobileNumber;
    data['password'] = password;
    return data;
  }
}

class StudentSignUpResponse {
  String? message;
  String? token;
  User? user;

  StudentSignUpResponse({this.message, this.token, this.user});

  StudentSignUpResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['token'] = token;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? fullName;

  User({this.id, this.fullName});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['full_name'] = fullName;
    return data;
  }
}

