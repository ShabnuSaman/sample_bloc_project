part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthSuccess extends AuthState {
  final String message;
  AuthSuccess(this.message);
}

final class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
