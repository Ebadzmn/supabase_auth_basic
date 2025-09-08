part of 'item_bloc.dart';

abstract class ItemEvent extends Equatable {
 @override
  List<Object> get props => [];
}

class LoadItemsEvent extends ItemEvent{}

class AddItemEvent extends ItemEvent{
  final String name;

  AddItemEvent(this.name);
   @override
  List<Object> get props => [name];
}

class RemoveItemEvent extends ItemEvent{
  final String id;

  RemoveItemEvent(this.id);
     @override
  List<Object> get props => [id];
}
