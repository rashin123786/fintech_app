import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth_bloc.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  void initState() {
    context.read<AuthBloc>().add(CheckPinEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is NeedCreatePin) {
          screenLockCreate(
            context: context,
            digits: 4,
            title: const Text(
              'Create PIN',
              style: TextStyle(color: Colors.white),
            ),
            onConfirmed: (pin) {
              context.read<AuthBloc>().add(CreatePinEvent(pin));
            },
          );
        }

        if (state is NeedUnlockPin) {
          screenLock(
            context: context,
            correctString: state.savedPin,
            title: const Text(
              'Enter PIN',
              style: TextStyle(color: Colors.white),
            ),
            canCancel: false,
            onUnlocked: () {
              context.pushReplacement('/mainshell');
            },
          );
        }

        if (state is Authenticated) {
          context.pushReplacement('/mainshell');
        }
      },
      child: Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
