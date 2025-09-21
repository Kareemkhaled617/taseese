import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/services/storage_service.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final StorageService storageService;

  AuthBloc(this.loginUseCase, this.storageService) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<CheckLoginStatus>(_onCheckLoginStatus);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await loginUseCase(event.emailOrPhone, event.password);

    await result.fold(
      (failure) async {
        if (failure is ValidationFailure) {
          emit(AuthError(failure.message));
        } else {
          emit(AuthError("Login failed. Please try again."));
        }
      },
      (user) async {
        await storageService.write("auth_token", user.token);
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onCheckLoginStatus(
    CheckLoginStatus event,
    Emitter<AuthState> emit,
  ) async {
    final token = await storageService.read("auth_token");
    if (token != null && token.isNotEmpty) {
      emit(AuthAuthenticated(User.empty().copyWith(token: token)));
    } else {
      emit(AuthLoggedOut());
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await storageService.delete("auth_token");
    emit(AuthLoggedOut());
  }

  Future<bool> isLoggedIn() async =>
      (await storageService.read("auth_token")) != null;

  Future<void> logout() async {
    await storageService.delete("auth_token");
    add(LogoutRequested());
  }
}
