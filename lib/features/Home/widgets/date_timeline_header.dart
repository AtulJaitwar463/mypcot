import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';

class DateTimelineHeader extends StatelessWidget {
  final String dateText;
  final String titleText;
  final String timelineLabel;
  final String calendarLabel;
  final VoidCallback? onTimelineTap;
  final VoidCallback? onCalendarTap;

  const DateTimelineHeader({
    super.key,
    required this.dateText,
    required this.titleText,
    required this.timelineLabel,
    required this.calendarLabel,
    this.onTimelineTap,
    this.onCalendarTap,
  });

  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dateText,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                titleText,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: AppColors.textPrimary,
                ),
              ),
              Row(
                children: [
                  _FilterPill(
                    label: timelineLabel,
                    icon: Icons.keyboard_arrow_down,
                    onTap: onTimelineTap,
                  ),
                  const SizedBox(width: 10),
                  _FilterPill(
                    label: calendarLabel,
                    icon: Icons.calendar_today_outlined,
                    iconFirst: true,
                    onTap: onCalendarTap,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool iconFirst;
  final VoidCallback? onTap;

  const _FilterPill({
    required this.label,
    required this.icon,
    this.iconFirst = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, size: 16, color: Colors.grey.shade600);
    final textWidget = Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Colors.grey.shade700,
      ),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: iconFirst
              ? [iconWidget, const SizedBox(width: 6), textWidget]
              : [textWidget, const SizedBox(width: 4), iconWidget],
        ),
      ),
    );
  }
}