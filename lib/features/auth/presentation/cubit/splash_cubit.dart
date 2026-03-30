import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/token_storage.dart';
import '../../domain/usecases/get_me_usecase.dart';
import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final TokenStorage tokenStorage;
  final GetMeUseCase getMeUseCase;

  SplashCubit({required this.tokenStorage, required this.getMeUseCase})
    : super(SplashInitial());

  Future<void> checkAuth() async {
    emit(SplashLoading());
    try {
      final hasToken = await tokenStorage.hasToken();
      if (!hasToken) {
        emit(SplashUnauthenticated());
        return;
      }

      // Verify token with /me API
      await getMeUseCase();
      emit(SplashAuthenticated());
    } catch (e) {
      // In case of error (e.g. 401 Unauthorized), treat as unauthenticated
      await tokenStorage.deleteToken();
      emit(SplashUnauthenticated());
    }
  }
}
