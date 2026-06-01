part of 'auth_bloc.dart';

abstract class AuthEvent {}

class CheckPinEvent extends AuthEvent {}

class CreatePinEvent extends AuthEvent {
  final String pin;

  CreatePinEvent(this.pin);
}

class LogoutEvent extends AuthEvent {}
