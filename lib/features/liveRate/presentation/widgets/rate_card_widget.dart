import 'package:flutter/material.dart';

class RateCard extends StatelessWidget {
  final String currency;
  final double rate;
  final bool isSelected;

  const RateCard({
    super.key,
    required this.currency,
    required this.rate,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("USD/$currency", style: const TextStyle(fontSize: 12)),

          const SizedBox(height: 8),

          TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 700),
            tween: Tween(begin: rate * .995, end: rate),
            builder: (_, value, __) {
              return Text(
                value.toStringAsFixed(4),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),

          const SizedBox(height: 4),

          const Row(
            children: [
              Icon(Icons.arrow_drop_down, color: Colors.red, size: 18),
              Text("0.02%", style: TextStyle(color: Colors.red)),
            ],
          ),
        ],
      ),
    );
  }
}
