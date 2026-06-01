import 'package:flutter/material.dart';

import '../../../../core/utils/mask_account.dart';
import '../../domain/entities/beneficiary_entity.dart';

class BeneficiaryCard extends StatelessWidget {
  final Beneficiary beneficiary;

  const BeneficiaryCard({super.key, required this.beneficiary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              child: Text(
                beneficiary.nickname.substring(0, 2).toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    beneficiary.nickname,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "${beneficiary.bankName} • ${beneficiary.country}",
                    style: TextStyle(fontSize: 12),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    maskAccount(beneficiary.accountNumber),
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

            if (beneficiary.recentTransfer)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Recent",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
