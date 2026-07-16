import 'package:flutter/material.dart';
import 'package:mypcot_app/features/Home/widgets/date_timeline_header.dart';
import 'package:mypcot_app/features/Home/widgets/order_history.dart';
import 'package:mypcot_app/features/Home/widgets/weekday_Selector.dart';

class DateSection extends StatelessWidget {
  const DateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        DateTimelineHeader(
          dateText: 'January, 23 2021',
          titleText: 'Today',
          timelineLabel: 'TIMELINE',
          calendarLabel: 'JAN, 2021',
          onTimelineTap: () {},
          onCalendarTap: () {},
        ),
        WeekDaySelector(
          days: const [
            DayItem(label: 'MON', date: 20),
            DayItem(label: 'TUE', date: 21),
            DayItem(label: 'WED', date: 22),
            DayItem(label: 'THU', date: 23),
            DayItem(label: 'FRI', date: 24),
            DayItem(label: 'SAT', date: 25),
            DayItem(label: 'SUN', date: 26),
          ],
          selectedIndex: 3,
          onDaySelected: (index) {},
        ),
        const SizedBox(height: 10),
        OrderHistoryTile(
          title: 'New order created',
          subtitle: 'New order created with Order',
          timeText: '09:00 AM',
          onTap: () {},
        ),
      ],
    );
  }
}
