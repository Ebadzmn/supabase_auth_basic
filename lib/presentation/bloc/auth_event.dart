part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthSignUpEvent extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String address;

  AuthSignUpEvent({required this.email, required this.password, required this.name, required this.address}); 
}


class AuthSignInEvent extends AuthEvent {
  final String email;
  final String password;

  AuthSignInEvent({required this.email, required this.password});
}

class AuthLoadProfileEvent extends AuthEvent {
  final String userId;

  AuthLoadProfileEvent(this.userId);
}
