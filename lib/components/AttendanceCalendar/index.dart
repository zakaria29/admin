import 'package:admin/models/attendance_model.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class AttendaceCalendar extends StatefulWidget {
  const AttendaceCalendar({super.key, required this.resource});
  final Map<String, List<Attendance>> resource;
  @override
  State<AttendaceCalendar> createState() => _AttendaceCalendarState();
}

class _AttendaceCalendarState extends State<AttendaceCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  Color getAttendanceColor(DateTime date) {
    List<Attendance> selectedList =
        widget.resource[DateFormat("yyyy-MM-dd").format(date)] ?? [];
    String? status =
        selectedList.isEmpty ? "none" : selectedList[0].status.toString();
    switch (status) {
      case 'true':
        return Colors.green.shade300;
      case 'false':
        return Colors.grey.shade400;
      default:
        return Colors.transparent; // Default color for no status
    }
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
                      color: getAttendanceColor(date),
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
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Keterangan",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.green.shade300,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Hadir",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Izin",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
