import 'package:flutter/material.dart';

class ExchangeHeader extends StatelessWidget {
  const ExchangeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Live Exchange Rates",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        Spacer(),

        IconButton(
          onPressed: () {
            Scaffold.of(context).openEndDrawer();
          },
          icon: Icon(Icons.menu_open_rounded),
        ),
      ],
    );
  }
}
