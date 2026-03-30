import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> register({
    required String username,
    required String email,
    required String password,
    required String gender,
    required String dob,
  }) async {
    return remoteDataSource.register(
      username: username,
      email: email,
      password: password,
      gender: gender,
      dob: dob,
    );
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<void> verifyOtp({required String email, required String otp}) async {
    return remoteDataSource.verifyOtp(email: email, otp: otp);
  }

  @override
  Future<UserEntity> getMe() async {
    return remoteDataSource.getMe();
  }
}
