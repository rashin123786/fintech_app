import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fintech_app/features/exchange/domain/usecases/calculate_fee_usecase.dart';
import 'package:fintech_app/features/liveRate/domain/usecases/live_rate_usecase.dart';
import 'package:fintech_app/features/transaction/domain/usecases/transaction_usecase.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_datasource.dart';
import '../../features/auth/data/repositories/auth_repo_impl.dart';
import '../../features/auth/domain/repositories/auth_repo.dart';
import '../../features/auth/domain/usecases/auth_usecases.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/beneficiary/data/datasources/beneficiary_local_datasource.dart';
import '../../features/beneficiary/data/repositories/beneficiary_repository_impl.dart';
import '../../features/beneficiary/domain/repositories/beneficiary_repository.dart';
import '../../features/beneficiary/domain/usecases/beneficiary_usecases.dart';
import '../../features/beneficiary/presentation/bloc/beneficiary_bloc.dart';
import '../../features/exchange/domain/usecases/get_exchange_rates.dart';
import '../../features/liveRate/data/datasources/rate_datasource.dart';
import '../../features/liveRate/data/repositories/rate_repo_impl.dart';
import '../../features/liveRate/domain/repositories/rate_repo.dart';
import '../../features/liveRate/presentation/bloc/rate_bloc.dart';
import '../../features/transaction/data/datasources/transaction_datasource.dart';
import '../../features/transaction/data/repositories/transacrion.repository.dart';
import '../../features/transaction/domain/repositories/transaction_repo.dart';
import '../../features/transaction/presentation/bloc/transaction_bloc.dart';
import '../connectivity/connectivity_provider.dart';
import '../network/dio_client.dart';

import '../../features/exchange/data/datasources/exchange_remote_datasource.dart';

import '../../features/exchange/data/repositories/exchange_repository_impl.dart';
import '../../features/exchange/domain/repositories/exchange_repository.dart';

import '../../features/exchange/presentation/bloc/exchange/exchange_bloc.dart';
import '../network/network_info.dart';
import '../storage/hive_service.dart';
import '../storage/secure_storage_service.dart';
import '../theme/theme_provider.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient());

  sl.registerLazySingleton<SecureStorageService>(() => SecureStorageService());
  sl.registerLazySingleton<HiveService>(() => HiveService());
  sl.registerLazySingleton<ThemeProvider>(() => ThemeProvider());
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<Connectivity>()),
  );
  sl.registerLazySingleton<ConnectivityProvider>(
    () => ConnectivityProvider(sl<NetworkInfo>()),
  );
  // Datasource
  sl.registerLazySingleton<ExchangeRemoteDataSource>(
    () => ExchangeRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<RateDataSource>(() => RateDataSourceImpl(sl()));
  sl.registerLazySingleton<BeneficiaryLocalDataSource>(
    () => BeneficiaryLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthDataSource>(() => AuthDataSourceImpl(sl()));
  // Repository
  sl.registerLazySingleton<ExchangeRepository>(
    () => ExchangeRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<RateRepository>(() => RateRepoImpl(sl()));
  sl.registerLazySingleton<BeneficiaryRepository>(
    () => BeneficiaryRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  // UseCase
  sl.registerLazySingleton<GetExchangeRatesUseCase>(
    () => GetExchangeRatesUseCase(sl()),
  );
  sl.registerLazySingleton<StreamRateUsecase>(() => StreamRateUsecase(sl()));
  sl.registerLazySingleton<HistoryRateUsecase>(() => HistoryRateUsecase(sl()));
  sl.registerLazySingleton<FeeCalculatorUsecase>(() => FeeCalculatorUsecase());
  sl.registerLazySingleton<BeneficiaryUseCase>(() => BeneficiaryUseCase(sl()));
  sl.registerLazySingleton<TransactionsUseCase>(
    () => TransactionsUseCase(sl()),
  );
  sl.registerLazySingleton<AuthUsecases>(() => AuthUsecases(sl()));
  // Bloc
  sl.registerFactory(
    () =>
        ExchangeBloc(sl<GetExchangeRatesUseCase>(), sl<FeeCalculatorUsecase>()),
  );
  sl.registerFactory(
    () => RateBloc(sl<StreamRateUsecase>(), sl<HistoryRateUsecase>()),
  );
  sl.registerFactory(() => BeneficiaryBloc(sl<BeneficiaryUseCase>()));
  sl.registerFactory(() => TransactionBloc(sl<TransactionsUseCase>()));
  sl.registerFactory(() => AuthBloc(sl<AuthUsecases>()));
}
