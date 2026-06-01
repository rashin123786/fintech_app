import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/currency/currency_bloc.dart';
import '../widgets/currency_list.dart';

class CurrencySearchScreen extends StatelessWidget {
  final List<Map<String, dynamic>> currencies;
  final String selectedCode;

  const CurrencySearchScreen({
    super.key,
    required this.currencies,
    required this.selectedCode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CurrencySearchBloc()
        ..add(
          CurrencySearchStarted(
            currencies: currencies,
            selectedCode: selectedCode,
          ),
        ),
      child: const _CurrencySearchView(),
    );
  }
}

class _CurrencySearchView extends StatelessWidget {
  const _CurrencySearchView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<CurrencySearchBloc, CurrencySearchState>(
      listenWhen: (prev, curr) => curr.pickedCode != null,
      listener: (context, state) => Navigator.pop(context, state.pickedCode),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Select Currency',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: const Column(
          children: [
            CurrencySearchBar(),
            Expanded(child: CurrencyList()),
          ],
        ),
      ),
    );
  }
}
