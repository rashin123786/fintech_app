// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'currency_event.dart';
part 'currency_state.dart';

class CurrencySearchBloc
    extends Bloc<CurrencySearchEvent, CurrencySearchState> {
  CurrencySearchBloc() : super(const CurrencySearchState()) {
    on<CurrencySearchStarted>(_onStarted);
    on<CurrencySearchQueryChanged>(_onQueryChanged);
    on<CurrencySearchItemSelected>(_onItemSelected);
  }

  void _onStarted(
    CurrencySearchStarted event,
    Emitter<CurrencySearchState> emit,
  ) {
    emit(
      state.copyWith(
        allCurrencies: event.currencies,
        filtered: event.currencies,
        selectedCode: event.selectedCode,
        query: '',
      ),
    );
  }

  void _onQueryChanged(
    CurrencySearchQueryChanged event,
    Emitter<CurrencySearchState> emit,
  ) {
    final q = event.query.toLowerCase().trim();
    final filtered = q.isEmpty
        ? state.allCurrencies
        : state.allCurrencies.where((c) {
            final code = (c['code'] as String? ?? '').toLowerCase();
            final name = (c['name'] as String? ?? '').toLowerCase();
            return code.contains(q) || name.contains(q);
          }).toList();

    emit(state.copyWith(query: event.query, filtered: filtered));
  }

  void _onItemSelected(
    CurrencySearchItemSelected event,
    Emitter<CurrencySearchState> emit,
  ) {
    emit(state.copyWith(selectedCode: event.code, pickedCode: event.code));
  }
}
