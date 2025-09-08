import 'package:cart_project/data/datasources/local/item_local_datasource.dart';
import 'package:cart_project/data/datasources/remote/auth_remote_datasource.dart';
import 'package:cart_project/data/repositories/auth/auth_repositories_impl.dart';
import 'package:cart_project/data/repositories/item_repository_impl.dart';
import 'package:cart_project/domain/repositories/item_repository.dart';
import 'package:cart_project/domain/repositories/user/auth_repositories.dart';
import 'package:cart_project/domain/usecases/auth/auth_usecase.dart';
import 'package:cart_project/domain/usecases/items_usecase.dart';
import 'package:cart_project/presentation/bloc/auth_bloc.dart';
import 'package:cart_project/presentation/item/item_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

Future <void> initDepandencies() async {

  getIt.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  getIt.registerLazySingleton<ItemLocalDatasource>(() => ItemLocalDatasource());
  getIt.registerLazySingleton<AuthRemoteDatasource>(() => AuthRemoteDatasourceImpl(getIt()));

  getIt.registerLazySingleton<ItemRepository>(() => ItemRepositoryImpl(getIt<ItemLocalDatasource>()));
  getIt.registerLazySingleton<AuthRepositories>(()=> AuthRepositoriesImpl(getIt<AuthRemoteDatasource>()));

  getIt.registerLazySingleton(() => GetItemUseCase(getIt<ItemRepository>()));
  getIt.registerLazySingleton(() => AddItemUsecase(getIt<ItemRepository>()));
  getIt.registerLazySingleton(() => RemoveItemUseCase(getIt<ItemRepository>()));
  getIt.registerLazySingleton(()=> SignUpUsecase(getIt()));
  getIt.registerLazySingleton(()=> SignInUsecase(getIt()));


  getIt.registerFactory(() => ItemBloc(
    getItemUseCase: getIt<GetItemUseCase>(),
    addItemUsecase: getIt<AddItemUsecase>(),
    removeItemUseCase: getIt<RemoveItemUseCase>(),
  ));
  getIt.registerFactory(()=> AuthBloc(
    signInUsecase: getIt<SignInUsecase>(),
    signUpUsecase: getIt<SignUpUsecase>(),
     remoteDatasource: getIt <AuthRemoteDatasource>()
  ));
}