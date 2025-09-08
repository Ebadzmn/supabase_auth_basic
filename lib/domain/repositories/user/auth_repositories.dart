import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/data/models/user/user_profile.dart';
import 'package:cart_project/domain/entities/user/user_entities.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepositories {
  Future <Either <Failures , UserEntities>> signUp (UserProfileModel model);
  Future <Either <Failures , UserEntities>> signIn (String email , String password);
  Future <Either <Failures , UserProfileModel>> getProfile (String userId);
}