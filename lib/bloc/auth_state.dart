part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {

}

final class AuthSuccess extends AuthState {
  final double lat;
  final double lon;

  AuthSuccess({required this.lat, required this.lon});
}

final class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}

final class AuthLoading extends AuthState {}