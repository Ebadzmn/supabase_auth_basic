part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  
  @override
  List<Object> get props => [];
}

 class AuthInitial extends AuthState {}
 class AuthLoading extends AuthState{}
 class AuthSucess extends AuthState{
  final UserEntities user;
  AuthSucess(this.user);
 }

 class AuthError extends AuthState{
  final String message;

  AuthError(this.message);
 }

