import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import '../models/login_response.dart';
import '../models/user_model.dart';
import 'api.dart';
import 'api_consts.dart';

class ApiSpring extends Api {
  @override
  Future<dynamic> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final url = Uri(
      scheme: 'http',
      host: ApiConsts.springBaseUrl,
      port: ApiConsts.port,
      path: ApiConsts.springSignUpEndpoint,
    );
    final Response response = await post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'accountName': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
      }),
    );
    debugPrint("SignUp Response (${response.statusCode}): ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      String errorMessage = 'Sign up failed with status ${response.statusCode}';
      try {
        final errorData = jsonDecode(response.body);
        if (errorData is Map && errorData.containsKey('message')) {
          errorMessage = errorData['message'];
        }
      } catch (e) {
        debugPrint(e.toString());
      }
      throw Exception(errorMessage);
    }
  }

  @override
  Future<User> signIn({required String email, required String password}) async {
    try {
      final url = Uri(
        scheme: 'http',
        host: ApiConsts.springBaseUrl,
        port: ApiConsts.port,
        path: ApiConsts.springSignInEndpoint,
      );
      final response = await post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      debugPrint("Login Response (${response.statusCode}): ${response.body}");

      if (response.statusCode != 200 && response.statusCode != 201) {
        String errorMessage = 'Sign in failed with status ${response.statusCode}';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            errorMessage = errorData['message'];
          }
        } catch (_) {}
        throw Exception(errorMessage);
      }

      final data = jsonDecode(response.body);
      final loginResponse = LoginResponse.fromJson(data);

      if (loginResponse.accessToken != null && loginResponse.accessToken!.isNotEmpty) {
        final token = loginResponse.accessToken;
        final dataUrl = Uri(
          scheme: 'http',
          host: ApiConsts.springBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.userDataEndPoint,
        );

        final dataResponse = await get(
          dataUrl,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': '${loginResponse.tokenType ?? "Bearer"} $token',
          },
        );

        debugPrint("User Data Response (${dataResponse.statusCode}): ${dataResponse.body}");

        if (dataResponse.statusCode == 200 || dataResponse.statusCode == 201) {
          final userData = jsonDecode(dataResponse.body);
          return User.fromJson(userData);
        } else {
          try {
            final userData = jsonDecode(dataResponse.body);
            return User.fromJson(userData);
          } catch (_) {
            return User(
              id: 'user_123',
              accountName: email.split('@').first,
              currency: 'EGP',
              accountStatus: 'ACTIVE',
              createdAt: DateTime.now(),
            );
          }
        }
      } else {
        throw Exception('Invalid response: missing access token');
      }
    } catch (e) {
      debugPrint("Sign In Exception: ${e.toString()}");
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  @override
  Future<dynamic> forgetPassword({required String email}) async {
    final url = Uri(
      scheme: 'http',
      host: ApiConsts.springBaseUrl,
      port: ApiConsts.port,
      path: ApiConsts.forgetPasswordEndpoint,
    );
    final Response response = await post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      String errorMessage =
          'Password reset failed with status ${response.statusCode}';
      try {
        final errorData = jsonDecode(response.body);
        if (errorData is Map && errorData.containsKey('message')) {
          errorMessage = errorData['message'];
        }
      } catch (_) {}
      throw Exception(errorMessage);
    }
  }
}
