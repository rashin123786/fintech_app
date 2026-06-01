import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_filter.dart';

class RangeSliderWidget extends StatefulWidget {
  const RangeSliderWidget({super.key});

  @override
  State<RangeSliderWidget> createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  RangeValues _rangeValues = const RangeValues(0, 10000);
  @override
  Widget build(BuildContext context) {
    return RangeSlider(
      min: 0,
      max: 100000,
      labels: RangeLabels(
        _rangeValues.start.round().toString(),
        _rangeValues.end.round().toString(),
      ),
      divisions: 1000,
      values: _rangeValues,
      onChanged: (value) {
        setState(() {
          _rangeValues = value;
        });

        context.read<TransactionBloc>().add(
          FilterTransactionsEvent(
            TransactionFilter(minAmount: value.start, maxAmount: value.end),
          ),
        );
      },
    );
  }
}
