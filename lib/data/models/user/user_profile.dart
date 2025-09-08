import 'package:cart_project/domain/entities/user/user_entities.dart';

class UserProfileModel extends UserEntities{
  UserProfileModel({required super.id, required super.email,required super.password, required super.name, required super.address});

  factory UserProfileModel.fromJson(Map<String , dynamic> json) {
    return UserProfileModel(id: json['id'], email: json['email'] ?? '', name: json['name'] ??'', address: json['address']?? '', password: '');
  }
  
  Map<String , dynamic> toJson() {
    return {
      'id' : id,
      'email' : email,
      'name' : name,
      'address' : address
    };
  }

    /// ✅ Model → Entity convert
  // UserEntities toEntity() {
  //   return UserEntities(
  //     id: id,
  //     email: email,
  //     name: name,
  //     address: address, password: '',
  //   );
  // }

}