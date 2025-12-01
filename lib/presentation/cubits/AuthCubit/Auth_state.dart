part of 'Auth_cubit.dart';

@immutable
sealed class AuthStateState {}

final class AuthInitial extends AuthStateState {}

final class AuthLoading extends AuthStateState {}

final class AuthAuthenticated extends AuthStateState {
  UserModel user;
  AuthAuthenticated(this.user);
}
class AuthUnAuthenticated extends AuthStateState {}
final class FalierAuth extends AuthStateState {
  final AuthError error;

  FalierAuth(this.error);
}
