class UserModel {
  final String token;
  final String userName;
  final String comId;

  UserModel({
    required this.token,
    required this.userName,
    required this.comId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['Token']?.toString() ?? '',
      userName: json['UserName']?.toString() ?? '',
      comId: json['ComId']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Token': token,
      'UserName': userName,
      'ComId': comId,
    };
  }
}