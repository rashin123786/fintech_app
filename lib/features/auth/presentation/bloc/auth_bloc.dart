// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';

import 'package:fintech_app/features/auth/domain/usecases/auth_usecases.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUsecases authUsecases;
  AuthBloc(this.authUsecases) : super(AuthInitial()) {
    on<CheckPinEvent>(_onCheckPin);
    on<CreatePinEvent>(_onCreatePin);
    on<LogoutEvent>(_onLogout);
  }
  Future<void> _onCheckPin(CheckPinEvent event, Emitter<AuthState> emit) async {
    final pin = await authUsecases.getSession();

    if (pin == null) {
      emit(NeedCreatePin());
    } else {
      emit(NeedUnlockPin(pin));
    }
  }

  Future<void> _onCreatePin(
    CreatePinEvent event,
    Emitter<AuthState> emit,
  ) async {
    await authUsecases.saveSession(event.pin);
    emit(Authenticated());
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    await authUsecases.logout();
    emit(Unauthenticated());
  }
}
