part of 'auth_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class NeedCreatePin extends AuthState {}

class NeedUnlockPin extends AuthState {
  final String savedPin;

  NeedUnlockPin(this.savedPin);
}

class Authenticated extends AuthState {}

class Unauthenticated extends AuthState {}
