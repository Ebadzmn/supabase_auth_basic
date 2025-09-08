import 'package:equatable/equatable.dart';

class UserEntities extends Equatable{

  final String id;
  final String email;
  final String password;
  final String name;
  final String address;

  UserEntities({required this.id, required this.email,required this.password ,required this.name, required this.address});
  @override
  // TODO: implement props
  List<Object?> get props => [id, email ,password, name, address];
}