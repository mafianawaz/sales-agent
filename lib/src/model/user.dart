class UserModel {
  String? sId;
  String? email;
  bool? otpStatus;
  String? facebookId;
  String? googleId;
  String? role;
  String? status;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? firstName;
  String? lastName;
  String? address;
  String? city;
  String? country;
  String? dob;
  String? gender;
  String? image;
  String? mobileNumber;
  String? nationality;

  UserModel(
      {this.sId,
        this.email,
        this.otpStatus,
        this.facebookId,
        this.googleId,
        this.role,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.firstName,
        this.lastName,
        this.address,
        this.city,
        this.country,
        this.dob,
        this.gender,
        this.image,
        this.mobileNumber,
        this.nationality});

  UserModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    otpStatus = json['otpStatus'];
    facebookId = json['facebookId'];
    googleId = json['googleId'];
    role = json['role'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    address = json['address'];
    city = json['city'];
    country = json['country'];
    dob = json['dob'];
    gender = json['gender'];
    image = json['image'];
    mobileNumber = json['mobileNumber'];
    nationality = json['nationality'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': sId,
      'email': email,
      'otpStatus': otpStatus,
      'facebookId': facebookId,
      'googleId': googleId,
      'role': role,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': iV,
      'firstName': firstName,
      'lastName': lastName,
      'address': address,
      'city': city,
      'country': country,
      'dob': dob,
      'gender': gender,
      'image': image,
      'mobileNumber': mobileNumber,
      'nationality': nationality,
    };
  }

}