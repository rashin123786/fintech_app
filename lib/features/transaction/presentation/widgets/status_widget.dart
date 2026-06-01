import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_filter.dart';

class StatusDropdownWidget extends StatefulWidget {
  const StatusDropdownWidget({super.key});

  @override
  State<StatusDropdownWidget> createState() => _StatusDropdownWidgetState();
}

class _StatusDropdownWidgetState extends State<StatusDropdownWidget> {
  String? selectedStatus;
  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedStatus,
      isExpanded: true,
      underline: const SizedBox(),
      hint: const Text("Status"),
      items: const [
        DropdownMenuItem(value: '', child: Text('All')),
        DropdownMenuItem(value: 'pending', child: Text('Pending')),
        DropdownMenuItem(value: 'processing', child: Text('Processing')),
        DropdownMenuItem(value: 'completed', child: Text('Completed')),
        DropdownMenuItem(value: 'failed', child: Text('Failed')),
        DropdownMenuItem(value: 'refunded', child: Text('Refunded')),
      ],
      onChanged: (value) {
        setState(() {
          selectedStatus = value;
        });

        context.read<TransactionBloc>().add(
          FilterTransactionsEvent(TransactionFilter(status: value)),
        );
      },
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: config.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: config.color),
      ),
      child: Text(
        config.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: config.color,
        ),
      ),
    );
  }
}

class _StatusConfig {
  final String label;
  final Color color;

  _StatusConfig(this.label, this.color);
}

_StatusConfig _getStatusConfig(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return _StatusConfig("Completed", Colors.green);

    case 'pending':
      return _StatusConfig("Pending", Colors.orange);

    case 'processing':
      return _StatusConfig("Processing", Colors.blue);

    case 'failed':
      return _StatusConfig("Failed", Colors.red);

    case 'refunded':
      return _StatusConfig("Refunded", Colors.purple);

    default:
      return _StatusConfig("Unknown", Colors.grey);
  }
}
