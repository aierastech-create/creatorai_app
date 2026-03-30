import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/token_storage.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register({
    required String username,
    required String email,
    required String password,
    required String gender,
    required String dob,
  });

  Future<UserModel> login({required String email, required String password});

  Future<void> verifyOtp({required String email, required String otp});

  Future<UserModel> getMe();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService apiService;
  final TokenStorage tokenStorage;

  AuthRemoteDataSourceImpl(this.apiService, this.tokenStorage);

  @override
  Future<UserModel> register({
    required String username,
    required String email,
    required String password,
    required String gender,
    required String dob,
  }) async {
    final response = await apiService.post(
      ApiConstants.signup,
      data: {
        'username': username,
        'email': email,
        'password': password,
        'gender': gender,
        'dob': dob,
        'profile_image': '',
        'social_links': {},
      },
    );

    // Some APIs return the token on signup too.
    // If so, we save it.
    if (response is Map && response.containsKey('access_token')) {
      final authResponse = AuthResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );
      await tokenStorage.saveToken(authResponse.accessToken);
      // Fetch user profile
      return getMe();
    }

    return UserModel.fromJson(Map<String, dynamic>.from(response));
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await apiService.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );

    final authResponse = AuthResponseModel.fromJson(
      Map<String, dynamic>.from(response),
    );
    await tokenStorage.saveToken(authResponse.accessToken);

    // After login, we fetch the user profile using the token (which is now in ApiService headers via interceptor)
    return getMe();
  }

  @override
  Future<void> verifyOtp({required String email, required String otp}) async {
    await apiService.post(
      ApiConstants.verifyOtp,
      data: {'email': email, 'otp': otp},
    );
  }

  @override
  Future<UserModel> getMe() async {
    final response = await apiService.get(ApiConstants.getMe);
    // If the response is wrapped in 'data'
    final userData = response is Map && response.containsKey('data')
        ? response['data']
        : response;
    return UserModel.fromJson(Map<String, dynamic>.from(userData));
  }
}
