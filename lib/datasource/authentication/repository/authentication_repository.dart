import '../../../models/user_model.dart';

abstract class AuthenticationRepository {
  Future<dynamic> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  });

  Future<User> signIn({
    required String email,
    required String password,
  });

  Future<dynamic> forgetPassword({
    required String email,
  });
}
