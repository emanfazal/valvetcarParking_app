import 'package:flutter/material.dart';

import '../../../../generated/assets.dart' show Assets;

class LocationField extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const LocationField({
    super.key,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
           Image.asset(Assets.iconsGpsFix),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const Icon(Icons.search),
          ],
        ),
      ),
    );
  }
}
