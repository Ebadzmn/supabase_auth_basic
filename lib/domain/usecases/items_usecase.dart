import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/domain/entities/item.dart';
import 'package:cart_project/domain/repositories/item_repository.dart';
import 'package:dartz/dartz.dart';

class GetItemUseCase {
  final ItemRepository repository;

  GetItemUseCase(this.repository);

  Future<Either <Failures , List<Item>>> call() {
    return repository.getItems();
  }
}


class AddItemUsecase{
  final ItemRepository repository;

  AddItemUsecase(this.repository);

  Future<Either <Failures , List<Item>>> call (String name) {
    return repository.addItem(name);
  }
}


class RemoveItemUseCase{
  final ItemRepository repository;

  RemoveItemUseCase(this.repository);

  Future<Either <Failures , List <Item>>> call (String id) {
    return repository.removeItem(id);
  }


}