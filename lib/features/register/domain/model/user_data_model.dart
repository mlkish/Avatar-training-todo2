class UserDataModel {
  String mobile;
  String name;

  UserDataModel ({required this.mobile, required this.name});

   factory UserDataModel.fromJson(Map<String, dynamic> json){
    return UserDataModel(name: json['name'], mobile: json['mobile'].toString());
  }
}