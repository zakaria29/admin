import 'package:admin/components/AttendanceCalendar/index.dart';
import 'package:admin/components/ImagePreview/index.dart';
import 'package:admin/models/attendance_model.dart';
import 'package:admin/models/payment_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/detail_player_screen/payment.dart';
import 'package:admin/pages/detail_player_screen/profile.dart';
import 'package:admin/pages/player_screen/index.dart';
import 'package:admin/services/attendance_service.dart';
import 'package:admin/services/player_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';

class DetailPlayerScreen extends StatefulWidget {
  const DetailPlayerScreen({super.key, required this.player});
  final Player player;

  @override
  State<DetailPlayerScreen> createState() => _DetailPlayerScreenState();
}

class _DetailPlayerScreenState extends State<DetailPlayerScreen> {
  Map<String, Payment> _payments = {};

  Map<String, List<Attendance>> _attendanceData = {};

  Future<void> fetchAttendaceData() async {
    final String token = await AuthService.getToken() ?? "";
    final String userId = widget.player.uuid;
    final response = await AttendanceService.getMyAttendance(userId, token);
    setState(() {
      _attendanceData = response;
    });
  }

  Future<void> fetchPayment() async {
    final String token = await AuthService.getToken() ?? "";

    final Map<String, Payment> response = await PlayerService.getPayment(
      userId: widget.player.uuid,
      token: token,
    );
    setState(() {
      _payments = response;
    });
  }

  void handleBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => PlayersScreen()),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    fetchPayment();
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
            "${widget.player.firstname} ${widget.player.lastname}",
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
                MaterialPageRoute(builder: (context) => PlayersScreen()),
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
                    "$imageUser/${widget.player.image}",
                  );
                },
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage("$imageUser/${widget.player.image}"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                widget.player.biography,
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
                    Tab(text: "SPP"),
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
                      PlayerProfile(player: widget.player),
                      PlayerPayment(payments: _payments, player: widget.player),
                      AttendaceCalendar(resource: _attendanceData),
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
