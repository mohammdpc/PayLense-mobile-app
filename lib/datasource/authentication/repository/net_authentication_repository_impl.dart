import '../../../api/api.net.dart';
import '../../../models/user_model.dart';
import '../authentication_datasource.dart';
import '../authentication_datasource_impl.dart';
import 'authentication_repository.dart';

class NetAuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationDatasource authenticationDatasource;

  NetAuthenticationRepositoryImpl({
    AuthenticationDatasource? authenticationDatasource,
    ApiDotNet? apiNet,
  }) : authenticationDatasource = authenticationDatasource ??
            AuthenticationDatasourceImpl(api: apiNet ?? ApiDotNet());

  @override
  Future<dynamic> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    return await authenticationDatasource.signUp(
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
    return authenticationDatasource.signIn(
      email: email,
      password: password,
    );
  }

  @override
  Future<dynamic> forgetPassword({
    required String email,
  }) async {
    return await authenticationDatasource.forgetPassword(
      email: email,
    );
  }
}
