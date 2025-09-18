import 'package:admin/components/AttendanceCalendar/index.dart';
import 'package:admin/models/attendance_model.dart';
import 'package:flutter/material.dart';

class AttendanceCalendar extends StatefulWidget {
  const AttendanceCalendar({super.key, required this.attendanceData});
  final Map<String, List<Attendance>> attendanceData;

  @override
  State<AttendanceCalendar> createState() => _AttendanceCalendarState();
}

class _AttendanceCalendarState extends State<AttendanceCalendar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: SingleChildScrollView(
        child: Column(
          spacing: 20,
          children: [
            Text(
              "Data Kehadiran Pelatih",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            AttendaceCalendar(resource: widget.attendanceData),
          ],
        ),
      ),
    );
  }
}
