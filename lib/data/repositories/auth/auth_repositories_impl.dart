import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/data/datasources/remote/auth_remote_datasource.dart';
import 'package:cart_project/data/models/user/user_profile.dart';
import 'package:cart_project/domain/entities/user/user_entities.dart';
import 'package:cart_project/domain/repositories/user/auth_repositories.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoriesImpl implements AuthRepositories{

  final AuthRemoteDatasource remote;

  AuthRepositoriesImpl(this.remote);
  @override
  Future<Either<Failures, UserEntities>> signUp(UserProfileModel model) async {

    try {
      final result = await remote.signUp(model);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Server Failed'));
    }
  }
  
  @override
  Future<Either<Failures, UserProfileModel>> getProfile(String userId) async{
    try {
      final result = await remote.getProfile(userId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Server Failed'));
    }
  }
  
  @override
  Future<Either<Failures, UserEntities>> signIn(String email, String password) async{
    try {
      final result = await remote.signIn(email, password);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Server Failed'));
    }
  }
  
}