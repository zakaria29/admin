import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/admin_model.dart';
import 'package:admin/services/admin_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key, this.admin});
  final Admin? admin;

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final TextEditingController password = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmationPassword = TextEditingController();

  Future<void> handleSubmit() async {
    final String token = await AuthService.getToken() ?? "";
    final String pwd = password.text;
    final String newPwd = newPassword.text;
    final String confirmPwd = confirmationPassword.text;
    final response = await AdminService.resetPassword(
      token: token,
      password: pwd,
      newPassword: newPwd,
      confirmationPassword: confirmPwd,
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
          content: SizedBox(
            height: 200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: password,
                  decoration: InputDecoration(hintText: "Password Lama"),
                ),
                TextFormField(
                  controller: newPassword,
                  decoration: InputDecoration(hintText: "Password Baru"),
                ),
                TextFormField(
                  controller: confirmationPassword,
                  decoration: InputDecoration(
                    hintText: "Konfirmasi Password Baru",
                  ),
                ),
              ],
            ),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              "Nama",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              "${widget.admin?.firstname ?? ""} ${widget.admin?.lastname ?? ""}",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Divider(color: Colors.blue.shade500),
            SizedBox(height: 10),
            Text(
              "Alamat",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(widget.admin?.address ?? "", style: TextStyle(fontSize: 20)),
            Divider(color: Colors.blue.shade500),
            SizedBox(height: 10),
            Text(
              "Telepon",
              style: TextStyle(
                color: Colors.blue.shade500,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(widget.admin?.phone ?? "", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Divider(color: Colors.blue.shade500),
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
                  password.text = "";
                  confirmationPassword.text = "";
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
