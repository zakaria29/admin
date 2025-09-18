import 'dart:convert';

import 'package:admin/components/PrimaryButton/index.dart';
import 'package:admin/components/Toast/index.dart';
import 'package:admin/pages/dashboard_screen/index.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  Future<void> handleLogin() async {
    try {
      if (_formKey.currentState!.validate()) {
        final String url = "$baseUrl/user/login";
        final Uri uri = Uri.parse(url);
        String basicAuth =
            "Basic ${base64Encode(utf8.encode('$basicAuthUsername:$basicAuthPassword'))}";
        String payload = jsonEncode({
          "username": _email.text,
          "password": _password.text,
        });
        final response = await http.post(
          uri,
          body: payload,
          headers: {
            "Authorization": basicAuth, // Add Basic Auth header
            "Content-Type": "application/json",
          },
        );
        final bodyResponse = jsonDecode(response.body);
        bool success = bodyResponse["success"] as bool;
        String message = bodyResponse["message"] as String;
        if (success) {
          String roleId = bodyResponse["data"]["user"]["roleId"] ?? "";
          if (roleId == adminRoleId) {
            ToastHelper.showSuccessToast(message);
            String token = bodyResponse["data"]["token"] ?? "";
            String userId = bodyResponse["data"]["user"]["uuid"] ?? "";
            String clubId = bodyResponse["data"]["user"]["clubId"] ?? "";
            AuthService.saveToken(token);
            AuthService.saveUserId(userId);
            AuthService.saveClubId(clubId);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
            );
          } else {
            ToastHelper.showWarningToast(
              "Anda tidak berhak untuk mengakses aplikasi ini",
            );
          }
        } else {
          ToastHelper.showErrorToast(message);
        }
      }
    } catch (e) {
      ToastHelper.showErrorToast(
        "Something were wrong. Message: ${e.toString()}",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.6,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/image/login.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  right: 20,
                  left: 20,
                  top: 0,
                  bottom: MediaQuery.of(context).size.height * 0.1,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Hi! Welcome Back",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Today is a new day. It's your day. You shape it. Sign in to start your football carrer.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.5,
            left: 0,
            bottom: 0,
            right: 0,
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(243, 244, 248, 1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Email",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "Masukkan Email Anda",
                            filled: true,
                            fillColor: Colors.white,
                            hoverColor: Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Color.fromRGBO(203, 24, 28, 1),
                                width: 1,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email harus diisi";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 30),
                        Text(
                          "Password",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: _password,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Masukkan Password Anda",
                            filled: true,
                            fillColor: Colors.white,
                            hoverColor: Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Color.fromRGBO(203, 24, 28, 1),
                                width: 1,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password harus diisi";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        PrimaryButton(label: "Log In", onPressed: handleLogin),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
