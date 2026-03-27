import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  void login(String email, String password) {
    if (email.trim().isEmpty || password.isEmpty) {
      emit(AuthError('Please fill in all fields'));
      return;
    }
    emit(AuthLoading());
    Future.delayed(const Duration(milliseconds: 800), () {
      emit(AuthAuthenticated());
    });
  }

  void signup(String name, String email, String password, String confirmPassword) {
    if (name.trim().isEmpty ||
        email.trim().isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      emit(AuthError('Please fill in all fields'));
      return;
    }
    if (password != confirmPassword) {
      emit(AuthError('Passwords do not match'));
      return;
    }
    emit(AuthLoading());
    Future.delayed(const Duration(milliseconds: 800), () {
      emit(AuthAuthenticated());
    });
  }

  void reset() => emit(AuthInitial());
}
