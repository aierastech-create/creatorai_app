import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  final VerifyOtpUseCase verifyOtpUseCase;

  VerifyOtpCubit(this.verifyOtpUseCase) : super(VerifyOtpInitial());

  Future<void> verifyOtp({required String email, required String otp}) async {
    emit(VerifyOtpLoading());
    try {
      await verifyOtpUseCase.call(email: email, otp: otp);
      emit(VerifyOtpSuccess());
    } catch (e) {
      emit(VerifyOtpError(e.toString()));
    }
  }
}
