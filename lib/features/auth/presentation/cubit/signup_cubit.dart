import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/register_usecase.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final RegisterUseCase registerUseCase;

  SignupCubit(this.registerUseCase) : super(SignupInitial());

  Future<void> signup({
    required String username,
    required String email,
    required String password,
    required String gender,
    required String dob,
  }) async {
    emit(SignupLoading());
    try {
      final user = await registerUseCase.call(
        username: username,
        email: email,
        password: password,
        gender: gender,
        dob: dob,
      );
      emit(SignupSuccess(user));
    } catch (e) {
      emit(SignupError(e.toString()));
    }
  }
}
