import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/theme_provider.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF1C1C1E)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    "https://avatars.githubusercontent.com/u/12345678?v=4",
                  ),
                ),
                const SizedBox(height: 10),
                const Text("John Doe", style: TextStyle(fontSize: 18)),
              ],
            ),
          ),

          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is Unauthenticated) {
                context.go('/');
              }
            },
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                context.read<AuthBloc>().add(LogoutEvent());
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text("Toggle Theme"),
            trailing: Switch.adaptive(
              value: context.watch<ThemeProvider>().isDark,
              onChanged: (_) => context.read<ThemeProvider>().toggleTheme(),
              thumbIcon: WidgetStateProperty.resolveWith((states) {
                return Icon(
                  context.watch<ThemeProvider>().isDark
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  size: 16,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
