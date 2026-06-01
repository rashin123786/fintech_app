import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:fintech_app/features/liveRate/domain/usecases/live_rate_usecase.dart';

import '../../domain/entities/rate_entity.dart';

part 'rate_event.dart';
part 'rate_state.dart';

class RateBloc extends Bloc<RateEvent, RateState> {
  final StreamRateUsecase usecase;
  final HistoryRateUsecase historyUsecase;

  StreamSubscription? subscription;
  Timer? countdownTimer;
  RateBloc(this.usecase, this.historyUsecase) : super(RateInitial()) {
    on<StartRateStream>(_startStream);
    on<_RatesUpdated>(_onRatesUpdated);
    on<RefreshRates>(_onRefreshTick);
    on<SelectCurrencyEvent>(_onCurrencySelected);
    on<StopRateStream>(_stopStream);
  }

  Future<void> _startStream(
    StartRateStream event,
    Emitter<RateState> emit,
  ) async {
    emit(RateLoading());

    int countdown = 30;

    countdownTimer?.cancel();

    countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      countdown--;

      if (countdown < 0) {
        countdown = 30;
      }

      add(RefreshRates(countdown));
    });

    subscription?.cancel();

    subscription = usecase.execute().listen((rateEntity) {
      add(_RatesUpdated(rateEntity));
    });
  }

  void _onRatesUpdated(_RatesUpdated event, Emitter<RateState> emit) async {
    final firstCurrency = event.rateEntity.rates.keys.first;
    final history = await historyUsecase.execute(firstCurrency);
    emit(
      RateLoaded(
        rates: event.rateEntity,
        refreshCount: 30,
        selectedCurrency: firstCurrency,
        chartHistory: history,
      ),
    );
  }

  void _onRefreshTick(RefreshRates event, Emitter<RateState> emit) {
    if (state is RateLoaded) {
      emit((state as RateLoaded).copyWith(refreshCount: event.seconds));
    }
  }

  Future<void> _onCurrencySelected(
    SelectCurrencyEvent event,
    Emitter<RateState> emit,
  ) async {
    if (state is! RateLoaded) return;

    final current = state as RateLoaded;

    final history = await historyUsecase.execute(event.currency);

    emit(
      current.copyWith(selectedCurrency: event.currency, chartHistory: history),
    );
  }

  void _stopStream(StopRateStream event, Emitter<RateState> emit) {
    subscription?.cancel();
    countdownTimer?.cancel();
  }
}
