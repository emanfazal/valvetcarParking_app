import 'package:flutter/material.dart';

class TitleDesc extends StatelessWidget {
  final String desc;

  const TitleDesc({super.key, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.local_parking, color: Colors.purple, size: 24),
            SizedBox(width: 8),
            Text(
              "Car Parking",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
        const SizedBox(height: 16),

        Text(
          desc,
          style: const TextStyle(
            fontSize: 18,
            height: 1.4,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
