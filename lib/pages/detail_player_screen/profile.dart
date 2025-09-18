import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/add_player_screen/index.dart';
import 'package:admin/services/player_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:flutter/material.dart';

class PlayerProfile extends StatefulWidget {
  const PlayerProfile({super.key, required this.player});
  final Player player;
  @override
  State<PlayerProfile> createState() => _PlayerProfileState();
}

class _PlayerProfileState extends State<PlayerProfile> {
  final TextEditingController newPassword = TextEditingController();
  Future<void> handleSubmit() async {
    final String token = await AuthService.getToken() ?? "";
    final String uuid = widget.player.uuid;
    final String password = newPassword.text;
    final response = await PlayerService.resetPassword(
      token: token,
      password: password,
      uuid: uuid,
    );

    if (response["success"] as bool) {
      ToastHelper.showSuccessToast(response["message"]);
    } else {
      ToastHelper.showErrorToast(response["message"]);
    }
  }

  void modalResetPassword(BuildContext ctx) async {
    showDialog(
      context: ctx,
      builder: (ctx) {
        return AlertDialog(
          title: Text(
            "Reset Password",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          content: TextFormField(
            controller: newPassword,
            decoration: InputDecoration(hintText: "Password Baru"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                handleSubmit();
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade800,
              ),
              child: Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  String formatDateTime(DateTime dateTime) {
    return "${_twoDigits(dateTime.day)}-${_twoDigits(dateTime.month)}-${dateTime.year}";
  }

  /// Helper function to add leading zero if needed
  String _twoDigits(int n) {
    return n.toString().padLeft(
      2,
      '0',
    ); // Ensures two-digit format (e.g., 01, 09)
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nama Lengkap",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              "${widget.player.firstname} ${widget.player.lastname}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 15),
            Text(
              "Tanggal Lahir",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              widget.player.dateOfBirth != ""
                  ? formatDateTime(DateTime.parse(widget.player.dateOfBirth))
                  : "",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 15),
            Text(
              "Alamat",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              widget.player.address,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 15),
            Text(
              "Telepon",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              widget.player.phone,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 15),
            Text(
              "Club",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              "${widget.player.club} ${widget.player.categoryLevel}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) =>
                              FormPlayerScreen(selectedPlayer: widget.player),
                    ),
                  );
                },
                label: Text("Ubah Profil"),
                icon: Icon(Icons.edit),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                ),
                onPressed: () {
                  newPassword.text = "";
                  modalResetPassword(context);
                },
                label: Text("Reset Password"),
                icon: Icon(Icons.lock),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
