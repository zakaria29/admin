import 'package:admin/components/ImagePreview/index.dart';
import 'package:admin/models/attendance_model.dart';
import 'package:admin/models/coach_model.dart';
import 'package:admin/models/salary_model.dart';
import 'package:admin/pages/coach_screen/index.dart';
import 'package:admin/pages/detail_coach_screen/attendance.dart';
import 'package:admin/pages/detail_coach_screen/profile.dart';
import 'package:admin/pages/detail_coach_screen/salary.dart';
import 'package:admin/services/attendance_service.dart';
import 'package:admin/services/coach_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';

class DetailCoachScreen extends StatefulWidget {
  const DetailCoachScreen({super.key, required this.coach});
  final Coach coach;
  @override
  State<DetailCoachScreen> createState() => _DetailCoachScreenState();
}

class _DetailCoachScreenState extends State<DetailCoachScreen> {
  Map<String, Salary> _salaries = {};

  Map<String, List<Attendance>> _attendanceData = {};

  Future<void> fetchAttendaceData() async {
    final String token = await AuthService.getToken() ?? "";
    final String userId = widget.coach.uuid;
    final response = await AttendanceService.getMyAttendance(userId, token);
    setState(() {
      _attendanceData = response;
    });
  }

  Future<void> fetchSalary() async {
    final String token = await AuthService.getToken() ?? "";

    final Map<String, Salary> response = await CoachService.getSalary(
      userId: widget.coach.uuid,
      token: token,
    );
    setState(() {
      _salaries = response;
    });
  }

  void handleBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => CoachsScreen()),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    fetchSalary();
    fetchAttendaceData();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade500,
          foregroundColor: Colors.white,
          title: Text(
            "${widget.coach.firstname} ${widget.coach.lastname}",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          leading: BackButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => CoachsScreen()),
              );
            },
          ),
        ),
        body: Container(
          color: Colors.blue.shade500,
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  ImagePreview.show(
                    context,
                    "$imageUser/${widget.coach.image}",
                  );
                },
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage("$imageUser/${widget.coach.image}"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                widget.coach.biography,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: TabBar(
                  indicatorColor: Colors.blue.shade600,
                  labelColor: Colors.blue.shade600,
                  unselectedLabelColor: Colors.black,
                  tabs: [
                    Tab(text: "Profile"),
                    Tab(text: "Gaji"),
                    Tab(text: "Kehadiran"),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(10),
                  color: Colors.grey.shade100,
                  child: TabBarView(
                    children: [
                      CoachProfile(coach: widget.coach),
                      CoachSalary(salaries: _salaries, coach: widget.coach),
                      AttendanceCalendar(attendanceData: _attendanceData),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
