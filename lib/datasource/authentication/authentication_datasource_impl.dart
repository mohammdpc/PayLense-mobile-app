import '../../api/api.dart';
import '../../models/user_model.dart';
import 'authentication_datasource.dart';

class AuthenticationDatasourceImpl implements AuthenticationDatasource {
  final Api api;

  AuthenticationDatasourceImpl({required this.api});

  @override
  Future<dynamic> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    return await api.signUp(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
  }

  @override
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    return api.signIn(
      email: email,
      password: password,
    );
  }

  @override
  Future<dynamic> forgetPassword({
    required String email,
  }) async {
    return await api.forgetPassword(
      email: email,
    );
  }
}
