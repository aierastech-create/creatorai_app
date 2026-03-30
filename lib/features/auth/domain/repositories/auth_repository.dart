import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> register({
    required String username,
    required String email,
    required String password,
    required String gender,
    required String dob,
  });

  Future<UserEntity> login({required String email, required String password});

  Future<void> verifyOtp({required String email, required String otp});

  Future<UserEntity> getMe();
}
