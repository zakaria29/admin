import 'package:admin/pages/player_screen/index.dart';
import 'package:flutter/material.dart';
import 'package:admin/pages/dashboard_screen/index.dart';
import 'package:admin/models/notification_model.dart' as notif;
import 'package:admin/services/notification_service.dart';
import 'package:admin/utils/auth_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key, required this.notifications});
  final List<notif.Notification> notifications;

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade500,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        title: Text("Notification"),
        leading: BackButton(
          color: Colors.white,
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
              (route) => false,
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child:
            widget.notifications.isEmpty
                ? Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Tidak ada notifikasi terbaru",
                    style: TextStyle(fontStyle: FontStyle.italic, fontSize: 18),
                  ),
                )
                : ListView.separated(
                  itemCount: widget.notifications.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) {
                    return Divider(color: Colors.blue.shade500);
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.all(10),
                        onTap: () async {
                          Widget destination = DashboardScreen();
                          if (widget.notifications[index].type.toUpperCase() ==
                              "PAYMENT") {
                            destination = PlayersScreen();
                          }
                          if (widget.notifications[index].type.toUpperCase() ==
                              "SPP") {
                            destination = PlayersScreen();
                          }
                          final String token =
                              await AuthService.getToken() ?? "";
                          final response = await NotificationService.markAsRead(
                            token: token,
                            uuid: widget.notifications[index].uuid,
                          );
                          if (response["success"] as bool) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => destination,
                              ),
                              (route) => false,
                            );
                          }
                        },
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            border: Border.all(color: Colors.blue.shade100),
                            borderRadius: BorderRadius.circular(10),
                            shape: BoxShape.rectangle,
                          ),
                          child: Icon(
                            Icons.notifications_active,
                            size: 30,
                            color: Colors.blue.shade800,
                          ),
                        ),
                        // title: Text(
                        //   widget.notifications[index].type,
                        //   style: TextStyle(
                        //     fontSize: 18,
                        //     color: Colors.blue.shade500,
                        //     fontWeight: FontWeight.w500,
                        //   ),
                        // ),
                        title: Text(
                          widget.notifications[index].message,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    );
                  },
                ),
      ),
    );
  }
}
