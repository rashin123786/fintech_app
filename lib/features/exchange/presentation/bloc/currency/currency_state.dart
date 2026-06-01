part of 'currency_bloc.dart';

class CurrencySearchState extends Equatable {
  final List<Map<String, dynamic>> allCurrencies;
  final List<Map<String, dynamic>> filtered;
  final String query;
  final String selectedCode;
  final String? pickedCode; // non-null only when user picks → trigger pop

  const CurrencySearchState({
    this.allCurrencies = const [],
    this.filtered = const [],
    this.query = '',
    this.selectedCode = '',
    this.pickedCode,
  });

  CurrencySearchState copyWith({
    List<Map<String, dynamic>>? allCurrencies,
    List<Map<String, dynamic>>? filtered,
    String? query,
    String? selectedCode,
    String? pickedCode,
  }) {
    return CurrencySearchState(
      allCurrencies: allCurrencies ?? this.allCurrencies,
      filtered: filtered ?? this.filtered,
      query: query ?? this.query,
      selectedCode: selectedCode ?? this.selectedCode,
      pickedCode:
          pickedCode, // intentionally not falling back — reset to null unless explicitly set
    );
  }

  @override
  List<Object?> get props => [filtered, query, selectedCode, pickedCode];
}
