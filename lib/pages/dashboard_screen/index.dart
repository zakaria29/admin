import 'package:admin/models/admin_model.dart';
import 'package:admin/pages/dashboard_screen/home.dart';
import 'package:admin/pages/dashboard_screen/profile.dart';
import 'package:admin/pages/login_screen/index.dart';
import 'package:admin/pages/notification_screen/index.dart';
import 'package:admin/services/admin_service.dart';
import 'package:admin/services/notification_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:badges/badges.dart' as badges;
import 'package:admin/models/notification_model.dart' as notif;

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<notif.Notification> notifications = [];
  final ScrollController _scrollController = ScrollController();
  Future<bool?> confirmForLogout(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // Rounded corners
          ),
          title: Row(
            children: [
              Icon(
                Icons.question_mark,
                color: Colors.orangeAccent,
              ), // Warning icon
              SizedBox(width: 8),
              Text("Confirmation"),
            ],
          ),
          content: Text("Apakah Anda yakin ingin keluar?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text("No", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade800,
              ),
              child: Text("Yes", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Future<void> handleLogout(BuildContext ctx) async {
    await AuthService.removeCategoryId();
    await AuthService.removeClubId();
    await AuthService.removeUserId();
    await AuthService.removeToken();
    Navigator.pushReplacement(
      ctx,
      MaterialPageRoute(builder: (ctx) => LoginScreen()),
    );
  }

  Future<void> fetchMe() async {
    final String token = await AuthService.getToken() ?? "";
    final String uuid = await AuthService.getUserId() ?? "";
    final Admin? myProfile = await AdminService.getAdminDetail(uuid, token);
    final notificationResult = await NotificationService.getNotification(
      token: token,
      userId: uuid,
    );
    setState(() {
      pageList = [Home(admin: myProfile), Profile(admin: myProfile)];
      isLoad = false;
      admin = myProfile;
      notifications = notificationResult;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchMe();
  }

  List<Widget> pageList = [];
  bool isLoad = true;
  int selectedIndex = 0;
  Admin? admin;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade500,
      appBar: AppBar(
        toolbarHeight: 100,
        actionsPadding: EdgeInsets.all(15),
        backgroundColor: Colors.blue.shade500,
        actions: [
          badges.Badge(
            position: badges.BadgePosition.topStart(),
            badgeContent: Text(
              notifications.length.toString(),
              style: TextStyle(color: Colors.white),
            ),
            showBadge: notifications.isNotEmpty, // Hide if count is 0
            child: IconButton(
              icon: Icon(Icons.notifications, size: 30, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            NotificationScreen(notifications: notifications),
                  ),
                );
              },
            ),
          ),
          IconButton(
            color: Colors.white,
            onPressed: () async {
              bool? confirm = await confirmForLogout(context);
              if (confirm!) {
                handleLogout(context);
              }
            },
            icon: Icon(Icons.logout_rounded),
          ),
        ],
        leading: Padding(
          padding: EdgeInsets.all(5),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue.shade50,
            ),
            child: Center(
              child:
                  isLoad
                      ? Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: SizedBox(height: 1),
                      )
                      : CircleAvatar(
                        backgroundImage: NetworkImage(
                          "$imageUser/${admin?.image}",
                        ),
                      ),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 2,
          children: [
            isLoad
                ? Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    width: 150,
                    height: 24,
                    color: Colors.grey.shade300,
                  ),
                )
                : Text(
                  "${admin?.firstname} ${admin?.lastname}",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
            isLoad
                ? Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    width: 100,
                    height: 16,
                    color: Colors.grey.shade300,
                  ),
                )
                : Text(
                  "Admin ${admin?.club}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),
          ],
        ),
      ),
      body:
          isLoad
              ? Center(child: CircularProgressIndicator())
              : Stack(
                children: [
                  Container(
                    color: Colors.blue.shade500,
                    height: double.infinity,
                    width: double.infinity,
                  ),
                  Positioned.fill(
                    top: 30,
                    right: 0,
                    left: 0,
                    bottom: 0,
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minWidth: double.infinity,
                                minHeight:
                                    MediaQuery.of(context).size.height - 120,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(243, 244, 248, 1),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                  ),
                                ),
                                child: pageList[selectedIndex],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      bottomNavigationBar: ClipRRect(
        child: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              selectedIndex = value;
              _scrollController.animateTo(
                0,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeOut,
              );
            });
          },
          currentIndex: selectedIndex,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue.shade500,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_rounded),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
