import 'package:bookingapp/core/blocs/signUp_Cubit/signup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpState());

  Future<void> signUp(
    String email,
    String password,
    String confirmPassword,
  ) async {
    if (email.isEmpty || !email.contains("@")) {
      emit(SignUpState(message: "Please enter a valid email"));
      return;
    }

    if (password.length < 6) {
      emit(SignUpState(message: "Password must be at least 6 characters"));
      return;
    }

    if (password != confirmPassword) {
      emit(SignUpState(message: "Passwords do not match"));
      return;
    }

    emit(state.copyWith(isLoading: true));

    await Future.delayed(const Duration(seconds: 2)); // simulating API call

    emit(SignUpState(isLoading: false, message: "Sign-up successful!"));
  }
}
