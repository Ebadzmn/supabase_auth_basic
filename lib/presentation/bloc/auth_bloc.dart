import 'package:bloc/bloc.dart';
import 'package:cart_project/core/error/failures.dart';
import 'package:cart_project/data/datasources/remote/auth_remote_datasource.dart';
import 'package:cart_project/data/models/user/user_profile.dart';
import 'package:cart_project/domain/entities/user/user_entities.dart';
import 'package:cart_project/domain/usecases/auth/auth_usecase.dart';
import 'package:equatable/equatable.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUsecase signUpUsecase;
  final SignInUsecase signInUsecase;
  final AuthRemoteDatasource remoteDatasource;
  AuthBloc({ required this.remoteDatasource,required this.signUpUsecase,required this.signInUsecase}) : super(AuthInitial()) {
    on<AuthSignUpEvent>(_signUp);
    on<AuthSignInEvent>(_signIn);
    on<AuthLoadProfileEvent>(_loadProfile);
  }

  Future<void> _signUp (AuthSignUpEvent event, Emitter<AuthState> emit) async {
    emit (AuthLoading());
    final model = UserProfileModel(
      id: '',
      email: event.email,
      password: event.password,
      name: event.name,
      address: event.address
    );
    final result = await signUpUsecase(model);

    result.fold((Failures) => emit(AuthError('SignUp Failed')),
    (user) => emit(AuthSucess(user)),
    );
  }

  Future <void> _signIn (AuthSignInEvent event , Emitter <AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await signInUsecase(event.email, event.password);
      result.fold((Failures) => emit(AuthError('SignUp Failed')), (user) => emit(AuthSucess(user)));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  } 
  Future <void> _loadProfile (AuthLoadProfileEvent event, Emitter <AuthState> emit) async {
    emit (AuthLoading());
    try {
      final result = await remoteDatasource.getProfile(event.userId);
      emit (AuthSucess(result));
    } catch (e) {
      emit (AuthError('Failed to load profile'));
    }
  }
}
