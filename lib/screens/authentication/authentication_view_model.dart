import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paylens/datasource/authentication/repository/net_authentication_repository_impl.dart';
import '../../models/user_model.dart';
import '../../datasource/authentication/repository/authentication_repository.dart';
import '../../datasource/authentication/repository/spring_authentication_repository_impl.dart';

abstract class AuthenticationState {}

class AuthenticationInitial extends AuthenticationState {}

class AuthenticationLoading extends AuthenticationState {}

class AuthenticationSuccess extends AuthenticationState {
  final String message;
  final User? user;
  final dynamic data;

  AuthenticationSuccess({required this.message, this.user, this.data});
}

class AuthenticationError extends AuthenticationState {
  final String message;

  AuthenticationError(this.message);
}

class AuthenticationViewModel extends Cubit<AuthenticationState> {
  final AuthenticationRepository repository;
  User? _currentUser;

  User? get currentUser => _currentUser;

  AuthenticationViewModel({AuthenticationRepository? repository})
      : repository = repository ?? SpringAuthenticationRepositoryImpl(),
        super(AuthenticationInitial());

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    emit(AuthenticationLoading());
    try {
      final user = await repository.signIn(
        email: email,
        password: password,
      );
      _currentUser = user;
      emit(AuthenticationSuccess(
        message: 'Sign in successful',
        user: user,
      ));
    } catch (e) {
      emit(AuthenticationError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    emit(AuthenticationLoading());
    try {
      final result = await repository.signUp(
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
      );
      emit(AuthenticationSuccess(
        message: 'Sign up successful',
        data: result,
      ));
    } catch (e) {
      emit(AuthenticationError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> forgetPassword({
    required String email,
  }) async {
    emit(AuthenticationLoading());
    try {
      final result = await repository.forgetPassword(
        email: email,
      );
      emit(AuthenticationSuccess(
        message: 'Password reset link sent!',
        data: result,
      ));
    } catch (e) {
      emit(AuthenticationError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  void logout() {
    _currentUser = null;
    emit(AuthenticationInitial());
  }
}
