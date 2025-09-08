import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/domain/entities/item.dart';
import 'package:dartz/dartz.dart';

abstract class ItemRepository {
  Future<Either<Failures , List<Item>>> getItems();
  Future<Either<Failures , List<Item>>> addItem(String name);
  Future<Either<Failures , List<Item>>> removeItem(String id);
}