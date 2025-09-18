import 'package:admin/models/training_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class EventCalendar extends StatefulWidget {
  const EventCalendar({
    super.key,
    required this.resource,
    required this.selectedTraining,
  });
  final Map<String, List<Training>> resource;
  final Function(List<Training>, DateTime) selectedTraining;
  @override
  State<EventCalendar> createState() => _EventCalendarState();
}

class _EventCalendarState extends State<EventCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  Color getColor(DateTime date) {
    List<Training>? selectedTraining =
        widget.resource[DateFormat("yyyy-MM-dd").format(date)];
    int countTraining = selectedTraining != null ? selectedTraining.length : 0;
    if (countTraining > 0) return Colors.redAccent.shade100;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 2,
            color: Colors.grey.shade300,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 5,
        children: [
          TableCalendar(
            focusedDay: _focusedDay,
            firstDay: DateTime(2020),
            lastDay: DateTime(2100),
            calendarFormat: CalendarFormat.month,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
                widget.selectedTraining(
                  widget.resource[DateFormat(
                            "yyyy-MM-dd",
                          ).format(selectedDay)] !=
                          null
                      ? widget.resource[DateFormat(
                        "yyyy-MM-dd",
                      ).format(selectedDay)]!
                      : [],
                  selectedDay,
                );
              });
            },
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, date, _) {
                return Center(
                  child: Container(
                    alignment: Alignment.center,
                    width: 40,
                    height: 40,
                    margin: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: getColor(date),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${date.day}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
