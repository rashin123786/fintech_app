// lib/presentation/screens/main_shell.dart
import 'package:fintech_app/core/theme/app_colors.dart';
import 'package:fintech_app/core/theme/app_typography.dart';
import 'package:fintech_app/features/exchange/presentation/screens/exchange_screen.dart';
import 'package:fintech_app/features/transaction/presentation/screens/transaction_history_screen.dart';
import 'package:flutter/material.dart';

import '../../../beneficiary/presentation/screens/beneficiary_screen.dart';
import '../../../liveRate/presentation/screens/live_rate_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    ExchangeScreen(),
    RateScreen(),
    BeneficiaryScreen(),
    TransactionHistotyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(width: 1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  index: 0,
                  selectedIndex: _selectedIndex,
                  icon: Icons.swap_horiz_rounded,
                  label: 'Exchange',
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                _NavItem(
                  index: 1,
                  selectedIndex: _selectedIndex,
                  icon: Icons.price_check,
                  label: 'Rates',
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                _NavItem(
                  index: 2,
                  selectedIndex: _selectedIndex,
                  icon: Icons.people_outline_rounded,
                  label: 'Beneficiaries',
                  onTap: () => setState(() => _selectedIndex = 2),
                ),
                _NavItem(
                  index: 3,
                  selectedIndex: _selectedIndex,
                  icon: Icons.receipt_long_outlined,
                  label: 'History',
                  onTap: () => setState(() => _selectedIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == selectedIndex;
    final color = isSelected ? AppColors.brand : AppColors.subtextLight;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.brand.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 3),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: color,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
