class StudentProfileModel {
	User? user;

	StudentProfileModel({this.user});

	StudentProfileModel.fromJson(Map<String, dynamic> json) {
		user = json['user'] != null ? User.fromJson(json['user']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = <String, dynamic>{};
		if (user != null) {
      data['user'] = user!.toJson();
    }
		return data;
	}
}

class User {
	int? id;
	String? fullName;
	dynamic image;
	dynamic institutionType;
	dynamic institutionName;
	dynamic className;
	int? year;
	String? admissionType;
	String? mobileNumber;
	dynamic email;
	dynamic deviceId;
	String? password;
	dynamic referer;
	dynamic otp;
	dynamic otpExpiresAt;
	String? createdAt;
	String? updatedAt;

	User({this.id, this.fullName, this.image, this.institutionType, this.institutionName, this.className, this.year, this.admissionType, this.mobileNumber, this.email, this.deviceId, this.password, this.referer, this.otp, this.otpExpiresAt, this.createdAt, this.updatedAt});

	User.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		fullName = json['full_name'];
		image = json['image'];
		institutionType = json['institution_type'];
		institutionName = json['institution_name'];
		className = json['class'];
		year = json['year'];
		admissionType = json['admission_type'];
		mobileNumber = json['mobile_number'];
		email = json['email'];
		deviceId = json['device_id'];
		password = json['password'];
		referer = json['referer'];
		otp = json['otp'];
		otpExpiresAt = json['otp_expires_at'];
		createdAt = json['created_at'];
		updatedAt = json['updated_at'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = <String, dynamic>{};
		data['id'] = id;
		data['full_name'] = fullName;
		data['image'] = image;
		data['institution_type'] = institutionType;
		data['institution_name'] = institutionName;
		data['class'] = className;
		data['year'] = year;
		data['admission_type'] = admissionType;
		data['mobile_number'] = mobileNumber;
		data['email'] = email;
		data['device_id'] = deviceId;
		data['password'] = password;
		data['referer'] = referer;
		data['otp'] = otp;
		data['otp_expires_at'] = otpExpiresAt;
		data['created_at'] = createdAt;
		data['updated_at'] = updatedAt;
		return data;
	}
}
