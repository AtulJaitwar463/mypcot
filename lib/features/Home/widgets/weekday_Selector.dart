import 'package:flutter/material.dart';

class DayItem {
  final String label;
  final int date;
  const DayItem({required this.label, required this.date});
}

class WeekDaySelector extends StatelessWidget {
  final List<DayItem> days;
  final int selectedIndex;
  final ValueChanged<int> onDaySelected;

  const WeekDaySelector({
    super.key,
    required this.days,
    required this.selectedIndex,
    required this.onDaySelected,
  });

  static const _selectedColor = Color(0xFF1FBF83);
  static const _navyText = Color(0xFF17233D);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(days.length, (i) {
          final isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onDaySelected(i),
            behavior: HitTestBehavior.opaque,
            child: Column(
              children: [
                Text(
                  days[i].label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? _selectedColor : Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  days[i].date.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? _selectedColor : _navyText,
                  ),
                ),
                const SizedBox(height: 6),
                if (isSelected)
                  Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: _selectedColor,
                      shape: BoxShape.circle,
                    ),
                  )
                else
                  const SizedBox(height: 5),
              ],
            ),
          );
        }),
      ),
    );
  }
}