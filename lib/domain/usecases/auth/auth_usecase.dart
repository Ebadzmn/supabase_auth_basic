import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/data/models/user/user_profile.dart';
import 'package:cart_project/domain/entities/user/user_entities.dart';
import 'package:cart_project/domain/repositories/user/auth_repositories.dart';
import 'package:dartz/dartz.dart';

class SignUpUsecase {
  final AuthRepositories repositories;

  SignUpUsecase(this.repositories);

  Future <Either <Failures , UserEntities>> call (UserProfileModel model) {
    return repositories.signUp(model);
  } 
}

class SignInUsecase {
  final AuthRepositories repositories;

  SignInUsecase(this.repositories);

  Future<Either <Failures , UserEntities>> call (String email , String password) {
    return repositories.signIn(email, password);
  }
}

class getProfileUsecase {
  final AuthRepositories repositories;

  getProfileUsecase(this.repositories);

  Future <Either <Failures , UserProfileModel>> call (String userId) {
    return repositories.getProfile(userId);
  }
}