import 'package:fintech_app/core/connectivity/connectivity_provider.dart';
import 'package:fintech_app/core/di/injection.dart';
import 'package:fintech_app/core/presentation/screens/no_internet_screen.dart';
import 'package:fintech_app/core/router/app_router.dart';
import 'package:fintech_app/core/storage/hive_service.dart';
import 'package:fintech_app/core/theme/app_theme.dart';
import 'package:fintech_app/core/theme/theme_provider.dart';
import 'package:fintech_app/features/exchange/presentation/bloc/currency/currency_bloc.dart';
import 'package:fintech_app/features/exchange/presentation/bloc/exchange/exchange_bloc.dart';
import 'package:fintech_app/features/liveRate/presentation/bloc/rate_bloc.dart';
import 'package:fintech_app/features/transaction/data/models/transaction_model.dart';
import 'package:fintech_app/features/transaction/presentation/bloc/transaction_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/beneficiary/presentation/bloc/beneficiary_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await initDependencies();
  await Hive.initFlutter();
  Hive.registerAdapter(TransactionModelAdapter());
  await HiveService().openTransactionBox();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<ThemeProvider>()),
        ChangeNotifierProvider(create: (_) => sl<ConnectivityProvider>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isConnected = context.watch<ConnectivityProvider>().isConnected;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ExchangeBloc>()..add(GetAvailableCurrenciesEvent()),
        ),
        BlocProvider(create: (_) => sl<RateBloc>()),
        BlocProvider(create: (_) => sl<BeneficiaryBloc>()),
        BlocProvider(create: (context) => sl<TransactionBloc>()),
        BlocProvider(create: (context) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<CurrencySearchBloc>()),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeProvider.themeMode,
        builder: (context, child) {
          return Stack(
            children: [child!, if (!isConnected) const NoInternetScreen()],
          );
        },
      ),
    );
  }
}
