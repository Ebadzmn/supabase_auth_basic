import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/data/datasources/local/item_local_datasource.dart';
import 'package:cart_project/domain/entities/item.dart';
import 'package:cart_project/domain/repositories/item_repository.dart';
import 'package:dartz/dartz.dart';

class ItemRepositoryImpl implements ItemRepository{
  final ItemLocalDatasource local;
  ItemRepositoryImpl(this.local);


  @override
  Future<Either<Failures, List<Item>>> addItem(String name) async {
    try {
      final items = await local.addItem(name);
      return Right(items);
    } catch (e) {
      return Left(ServerFailure('Failed to add items'));
    }
  }

  @override
  Future<Either<Failures, List<Item>>> getItems() async{
    try {
      final items = await local.getItems();
      return Right(items);
    } catch (e) {
      return Left(CacheFailure('Failed to load data'));
    }
  }

  @override
  Future<Either<Failures, List<Item>>> removeItem(String id) async{
    try {
      final items = await local.removeItem(id);
      return Right(items);
    } catch (e) {
      return Left(ServerFailure('Failed to remove item'));
    }
  }

}