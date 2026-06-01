import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/currency/currency_bloc.dart';

class CurrencySearchBar extends StatelessWidget {
  const CurrencySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                autofocus: true,
                style: const TextStyle(fontSize: 15),
                decoration: const InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  enabledBorder: OutlineInputBorder(),
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Search currency or country…',
                  hintStyle: TextStyle(fontSize: 14),
                  isDense: true,
                ),
                onChanged: (q) => context.read<CurrencySearchBloc>().add(
                  CurrencySearchQueryChanged(q),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CurrencyList extends StatelessWidget {
  const CurrencyList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CurrencySearchBloc, CurrencySearchState>(
      builder: (context, state) {
        if (state.filtered.isEmpty) {
          return const Center(
            child: Text('No currencies found', style: TextStyle(fontSize: 14)),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: state.filtered.length,
          itemBuilder: (context, index) {
            final c = state.filtered[index];
            final code = c['code'] as String? ?? '';
            return _CurrencyTile(
              code: code,
              name: c['name'] as String? ?? code,
              flag: c['flag'] as String? ?? '',
              isSelected: code == state.selectedCode,
              onTap: () => context.read<CurrencySearchBloc>().add(
                CurrencySearchItemSelected(code),
              ),
            );
          },
        );
      },
    );
  }
}

class _CurrencyTile extends StatelessWidget {
  final String code, name, flag;
  final bool isSelected;
  final VoidCallback onTap;

  const _CurrencyTile({
    required this.code,
    required this.name,
    required this.flag,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF0057FF).withValues(alpha: 0.12)
              : null,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0057FF).withValues(alpha: 0.5)
                : Colors.white10,
            width: isSelected ? 1 : 0.5,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    name,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF0057FF),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
