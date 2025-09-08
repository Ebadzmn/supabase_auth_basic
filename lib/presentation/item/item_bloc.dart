import 'package:bloc/bloc.dart';
import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/domain/entities/item.dart';
import 'package:cart_project/domain/usecases/items_usecase.dart';
import 'package:equatable/equatable.dart';

part 'item_event.dart';
part 'item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final GetItemUseCase getItemUseCase;
  final AddItemUsecase addItemUsecase;
  final RemoveItemUseCase removeItemUseCase;
  ItemBloc({
    required this.getItemUseCase , required this.addItemUsecase , required this.removeItemUseCase
  }) : super(ItemInitial()) {
    on<LoadItemsEvent>(_onload);
    on<AddItemEvent>(_onAdd);
    on<RemoveItemEvent>(_onRemove);
  }

  Future<void>_onload(LoadItemsEvent event , Emitter <ItemState> emit) async {
    emit (ItemLoading());
    final result = await getItemUseCase();
    result.fold((Failures) => emit(ItemError(Failures.message)),
    (items) => emit(ItemLoaded(items))
    );
  }

  Future<void>_onAdd(AddItemEvent event , Emitter<ItemState> emit) async {
    // emit (ItemLoading());
    if (state is ItemLoaded) {
      final currentState = state as ItemLoaded;
    }
    final result = await addItemUsecase(event.name);
    result.fold((Failures) => emit(ItemError(Failures.message)), 
    (items) => emit(ItemLoaded(items))
    );
  }

  Future<void>_onRemove(RemoveItemEvent event , Emitter <ItemState> emit) async {
    if (state is ItemLoaded) {
      final currentState = state as ItemLoaded;
    }
    final result = await removeItemUseCase(event.id);
     result.fold((Failures) => emit(ItemError(Failures.message)), 
    (items) => emit(ItemLoaded(items))
    );
  }
}
