import 'package:fintech_app/features/exchange/presentation/screens/exchange_screen.dart';
import 'package:fintech_app/features/exchange/presentation/screens/main_shell.dart';
import 'package:fintech_app/features/transaction/presentation/screens/transaction_history_screen.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/auth_screen.dart';
import '../../features/beneficiary/presentation/screens/add_beneficiary_screen.dart';
import '../../features/beneficiary/presentation/screens/beneficiary_screen.dart';
import '../../features/liveRate/presentation/screens/live_rate_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const AuthScreen()),
    GoRoute(path: '/mainshell', builder: (context, state) => const MainShell()),

    GoRoute(path: '/exchange', builder: (context, state) => ExchangeScreen()),
    GoRoute(path: '/rates', builder: (context, state) => const RateScreen()),
    GoRoute(
      path: '/beneficiaries',
      builder: (context, state) => const BeneficiaryScreen(),
    ),
    GoRoute(
      path: '/addBeneficiary',
      builder: (context, state) => const AddBeneficiaryScreen(),
    ),
    GoRoute(
      path: '/transactions',
      builder: (context, state) => const TransactionHistotyScreen(),
    ),
  ],
);
