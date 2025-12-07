import 'package:flutter/material.dart';

class TimePickerField extends StatelessWidget {
  final String time;
  final VoidCallback onTap;

  const TimePickerField({
    super.key,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time),
            const Icon(Icons.access_time_sharp),
          ],
        ),
      ),
    );
  }
}
