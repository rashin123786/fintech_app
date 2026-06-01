import 'dart:developer';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';

import 'package:fintech_app/features/exchange/domain/usecases/calculate_fee_usecase.dart';

import '../../../domain/entities/fee_entity.dart';
import '../../../domain/usecases/get_exchange_rates.dart';

part 'exchange_event.dart';
part 'exchange_state.dart';

class ExchangeBloc extends Bloc<ExchangeEvent, ExchangeState> {
  final GetExchangeRatesUseCase repository;
  final FeeCalculatorUsecase feeCalculator;
  List<Map<String, dynamic>> currencies = [];
  ExchangeBloc(this.repository, this.feeCalculator) : super(ExchangeInitial()) {
    // on<FetchExchangeRates>(_fetchRates);
    on<ConvertCurrencyEvent>(_onConvertCurrency);
    on<GetAvailableCurrenciesEvent>(_onGetAvailableCurrencies);
    on<ChangeSendCurrencyEvent>((event, emit) {
      if (state is AvailableCurrenciesLoaded) {
        final currentState = state as AvailableCurrenciesLoaded;

        emit(currentState.copyWith(selectedSendCurrency: event.currency));
      }
    });
    on<ChangeReceiveCurrencyEvent>((event, emit) {
      if (state is AvailableCurrenciesLoaded) {
        final currentState = state as AvailableCurrenciesLoaded;

        emit(currentState.copyWith(selectedReceiveCurrency: event.currency));
      }
    });
    on<SwapCurrenciesEvent>(_onSwap);
  }

  Future<void> _onConvertCurrency(
    ConvertCurrencyEvent event,
    Emitter<ExchangeState> emit,
  ) async {
    if (state is AvailableCurrenciesLoaded) {
      final currentState = state as AvailableCurrenciesLoaded;

      final rate = await repository.convertCurrencyUseCase(
        from: event.from,
        to: event.to,
      );

      final Decimal amount = Decimal.parse(event.amount.toString());

      final Decimal exchangeRate = Decimal.parse(rate.toString());

      final fee = feeCalculator.calculate(
        amount: amount,
        exchangeRate: exchangeRate,
        sendCurrency: event.from,
        receiveCurrency: event.to,
      );

      emit(
        currentState.copyWith(
          amount: event.amount,
          rate: rate,
          convertedAmount: fee.recipientGets.toDouble(),
          feeCalculation: fee,
        ),
      );
    }
  }

  Future<void> _onGetAvailableCurrencies(
    GetAvailableCurrenciesEvent event,
    Emitter<ExchangeState> emit,
  ) async {
    emit(ExchangeLoading());

    try {
      currencies = await repository.getAvailableCurrenciesUseCase();
      emit(
        AvailableCurrenciesLoaded(
          currencies: currencies,
          selectedSendCurrency: "USD",
          selectedReceiveCurrency: "INR",
        ),
      );
      //add(ConvertCurrencyEvent(from: "USD", to: "INR", amount: 1));
    } catch (e) {
      log('Error fetching available currencies: $e'); // Debug log
    }
  }

  Future<void> _onSwap(
    SwapCurrenciesEvent event,
    Emitter<ExchangeState> emit,
  ) async {
    // Step 1 — swap the selected currencies in state
    // (reuse your existing ChangeSend + ChangeReceive events so
    //  state updates happen through the same path as before)
    add(ChangeSendCurrencyEvent(event.newFrom));
    add(ChangeReceiveCurrencyEvent(event.newTo));

    // Step 2 — reconvert with the swapped pair
    add(
      ConvertCurrencyEvent(
        from: event.newFrom,
        to: event.newTo,
        amount: event.amount,
      ),
    );
  }
}
