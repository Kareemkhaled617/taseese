part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String emailOrPhone;
  final String password;

  const LoginRequested(this.emailOrPhone, this.password);

  @override
  List<Object?> get props => [emailOrPhone, password];
}

class CheckLoginStatus extends AuthEvent {}

class LogoutRequested extends AuthEvent {}
