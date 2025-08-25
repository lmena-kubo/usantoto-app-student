import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';

class ItemCalendar extends StatelessWidget {
  final Function(List<DateTime> dates) onSelect;
  final List<DateTime> datesSelected;
  final DateTime? firstDate;
  final DateTime? endDate;
  final CalendarDatePicker2Type? calendarDatePicker2Type;
  const ItemCalendar({super.key, required this.onSelect, required this.datesSelected, this.calendarDatePicker2Type, this.firstDate, this.endDate});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * .4
        ),
        child: CalendarDatePicker2(
          config: CalendarDatePicker2Config(
              firstDate: firstDate,
              lastDate: endDate,
              calendarType: calendarDatePicker2Type ?? CalendarDatePicker2Type.single,
              daySplashColor: AppColors.bluePrimary,
              selectedDayHighlightColor: AppColors.bluePrimary,
          ),
          value: datesSelected,
          onValueChanged: (dates) => onSelect(dates),
        ),
    );
  }
}
