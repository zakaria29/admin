import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

class ToastHelper {
  static void showToast(
    String message, {
    Color backgroundColor = Colors.black,
    Color textColor = Colors.white,
    ToastGravity gravity = ToastGravity.TOP,
    int duration = 2, // Duration in seconds
  }) {
    // Convert Flutter Color to hex string for web compatibility
    // ignore: deprecated_member_use
    String webBgColor = "#${backgroundColor.value.toRadixString(16).substring(2)}";

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: gravity,
      backgroundColor: backgroundColor, // Works for mobile
      textColor: textColor,
      fontSize: 16.0,
      webBgColor: "linear-gradient(to right, $webBgColor, $webBgColor)", // Works for Web
    );
  }

  // ✅ Predefined Toasts
  static void showSuccessToast(String message) {
    showToast(message, backgroundColor: Colors.green.shade700);
  }

  static void showErrorToast(String message) {
    showToast(message, backgroundColor: Colors.red.shade700);
  }

  static void showWarningToast(String message) {
    showToast(message, backgroundColor: Colors.orange.shade700);
  }

  static void showInfoToast(String message) {
    showToast(message, backgroundColor: Colors.blue.shade700);
  }
}
