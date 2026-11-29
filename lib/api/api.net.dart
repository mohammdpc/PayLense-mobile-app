import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import '../models/dot_net_models/dot_net_models.dart';
import '../models/user_model.dart';
import 'api.dart';
import 'api_consts.dart';

class ApiDotNet extends Api {
  final int maximumRetries = 5;

  String _extractErrorMessage(Response response, String fallback) {
    String errorMessage = '$fallback (${response.statusCode})';
    try {
      final errorData = jsonDecode(response.body);
      if (errorData is Map && errorData.containsKey('message')) {
        errorMessage = errorData['message'];
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return errorMessage;
  }

  // 1. SIGN UP
  @override
  Future<SignUpResponse> signUp({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final request = SignUpRequest(
      fullName: name,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
    return signUpWithModel(request);
  }

  Future<SignUpResponse> signUpWithModel(SignUpRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetSignUpEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet SignUp Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return SignUpResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Sign up failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in signUpWithModel (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('signUpWithModel failed after $maximumRetries retries');
  }

  // 2. VERIFY EMAIL
  Future<VerifyEmailResponse> verifyEmail(VerifyEmailRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetVerifyEmailEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet VerifyEmail Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return VerifyEmailResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Email verification failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in verifyEmail (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('verifyEmail failed after $maximumRetries retries');
  }

  // 3. VERIFY PHONE
  Future<VerifyPhoneResponse> verifyPhone(VerifyPhoneRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetVerifyPhoneEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet VerifyPhone Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return VerifyPhoneResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Phone verification failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in verifyPhone (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('verifyPhone failed after $maximumRetries retries');
  }

  // 4. RESEND OTP
  Future<ResendOtpResponse> resendOtp(ResendOtpRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetResendOtpEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet ResendOtp Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return ResendOtpResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Resend OTP failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in resendOtp (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('resendOtp failed after $maximumRetries retries');
  }

  // 5. SIGN IN
  @override
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    final signInReq = SignInRequest(identifier: email, password: password);
    final signInRes = await signInWithModel(signInReq);

    if (signInRes.token != null && signInRes.token!.isNotEmpty) {
      try {
        final profileRes = await getProfile(signInRes.token!);
        final profile = profileRes.data;
        return User(
          id: profile?.id ?? 'net-uuid',
          accountName: profile?.fullName ?? email.split('@').first,
          currency: 'USD',
          accountStatus: 'ACTIVE',
          createdAt: DateTime.now(),
        );
      } catch (_) {}
    }

    return User(
      id: 'net-uuid',
      accountName: email.split('@').first,
      currency: 'USD',
      accountStatus: 'ACTIVE',
      createdAt: DateTime.now(),
    );
  }

  Future<SignInResponse> signInWithModel(SignInRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetSignInEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet SignIn Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return SignInResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Sign in failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in signInWithModel (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('signInWithModel failed after $maximumRetries retries');
  }

  // 6. SIGN IN - VERIFY 2FA
  Future<Verify2FaResponse> verify2Fa(Verify2FaRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetVerify2FAEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet Verify2FA Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return Verify2FaResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, '2FA verification failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in verify2Fa (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('verify2Fa failed after $maximumRetries retries');
  }

  // 7. REFRESH TOKEN
  Future<RefreshTokenResponse> refreshToken(RefreshTokenRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetRefreshEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet RefreshToken Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return RefreshTokenResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Token refresh failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in refreshToken (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('refreshToken failed after $maximumRetries retries');
  }

  // 8. LOG OUT
  Future<LogoutResponse> logout(LogoutRequest request) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetLogoutEndpoint,
        );
        final response = await post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request.toJson()),
        );
        debugPrint("DotNet Logout Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          if (response.body.isNotEmpty) {
            try {
              return LogoutResponse.fromJson(jsonDecode(response.body));
            } catch (_) {}
          }
          return const LogoutResponse(success: true, message: 'Logged out successfully');
        } else {
          throw Exception(_extractErrorMessage(response, 'Logout failed'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in logout (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('logout failed after $maximumRetries retries');
  }

  // 9. CURRENT USER PROFILE
  Future<UserProfileResponse> getProfile(String token) async {
    int attempts = 0;
    Object? lastError;
    while (attempts < maximumRetries) {
      attempts++;
      try {
        final url = Uri(
          scheme: 'http',
          host: ApiConsts.dotNetBaseUrl,
          port: ApiConsts.port,
          path: ApiConsts.dotNetMeEndpoint,
        );
        final response = await get(
          url,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
        debugPrint("DotNet Me Response (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return UserProfileResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(_extractErrorMessage(response, 'Failed to fetch user profile'));
        }
      } catch (e) {
        lastError = e;
        debugPrint("Error in getProfile (Attempt $attempts/$maximumRetries): $e");
        if (attempts >= maximumRetries) {
          rethrow;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempts));
      }
    }
    throw lastError ?? Exception('getProfile failed after $maximumRetries retries');
  }

  @override
  Future<dynamic> forgetPassword({
    required String email,
  }) async {
    return resendOtp(ResendOtpRequest(identifier: email));
  }
}
