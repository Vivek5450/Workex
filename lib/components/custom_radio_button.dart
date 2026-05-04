import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class CustomRadioButton<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final String label;
  final Color activeColor;
  final Color inactiveColor;
  final Color labelColor;

  const CustomRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.label,
    this.activeColor = kBlue,
    this.inactiveColor = Colors.grey,
    this.labelColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? activeColor : inactiveColor,
                  width: 2,
                ),
                color: isSelected ? activeColor : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                Icons.check,
                color: kWhiteColor,
                size: 16,
              )
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(fontSize: 15, color: labelColor),
            ),
          ],
        ),
      ),
    );
  }
}
