import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Live Rates",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

        Row(
          children: const [
            CircleAvatar(radius: 4, backgroundColor: Colors.green),
            SizedBox(width: 6),
            Text("Streaming", style: TextStyle(color: Colors.green)),
          ],
        ),
      ],
    );
  }
}
