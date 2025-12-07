import 'package:flutter/material.dart';

class DatePickerField extends StatelessWidget {
  final String date;
  final VoidCallback onTap;

  const DatePickerField({
    super.key,
    required this.date,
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
            Text(date),
            const Icon(Icons.calendar_month_outlined),
          ],
        ),
      ),
    );
  }
}
