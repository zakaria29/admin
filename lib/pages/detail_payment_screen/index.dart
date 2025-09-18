import 'dart:io';

import 'package:admin/components/ImagePreview/index.dart';
import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/payment_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/detail_player_screen/index.dart';
import 'package:admin/services/player_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/formatter.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';

class PaymentDetails extends StatefulWidget {
  const PaymentDetails({
    super.key,
    required this.payment,
    required this.periode,
    required this.player,
  });
  final PaymentModel payment;
  final String periode;
  final Player player;
  @override
  State<PaymentDetails> createState() => _PaymentDetailsState();
}

class _PaymentDetailsState extends State<PaymentDetails> {
  File? selectedFile;
  bool isLoad = false;

  Future<bool?> confirmForPayment(BuildContext context) async {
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
          content: Text("Apakah Anda yakin ingin konfirmasi pembayaran ini?"),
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

  Future<void> handleSubmit() async {
    try {
      setState(() {
        isLoad = true;
      });
      final String token = await AuthService.getToken() ?? "";
      final String uuid = widget.payment.uuid;
      final Map<String, dynamic> response = await PlayerService.confirmPayment(
        token: token,
        uuid: uuid,
      );
      setState(() {
        isLoad = false;
      });
      if (response["success"]) {
        ToastHelper.showSuccessToast(response["message"]);
        await Future.delayed(Duration(seconds: 2));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPlayerScreen(player: widget.player),
          ),
        );
      } else {
        ToastHelper.showWarningToast(response["message"]);
      }
    } catch (e) {
      setState(() {
        isLoad = false;
      });
      ToastHelper.showErrorToast(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        title: Text("Detail SPP"),
      ),
      backgroundColor: Colors.blue.shade500,
      body: Container(
        padding: EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Detail SPP Pemain ${widget.periode}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                Divider(color: Colors.grey.shade500),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Nominal SPP",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      Formatter.formatCurrency(widget.payment.amount),
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Status Pembayaran",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      widget.payment.statusPayment
                          ? widget.payment.statusConfirm
                              ? "Terbayar"
                              : "Menunggu Konfirmasi Admin"
                          : "Belum Dibayar",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color:
                            widget.payment.statusPayment
                                ? widget.payment.statusConfirm
                                    ? Colors.green
                                    : Colors.orangeAccent
                                : Colors.red,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Waktu Pembayaran",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      widget.payment.statusPayment
                          ? Formatter.formatDateTimeID(
                            DateTime.parse(widget.payment.paymentDate),
                          )
                          : "-",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),
                Column(
                  children: [
                    Text(
                      "Bukti Pembayaran",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    widget.payment.evidence == ""
                        ? Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                          child: Icon(Icons.image),
                        )
                        : GestureDetector(
                          onTap: () {
                            ImagePreview.show(
                              context,
                              "$imageSPP/${widget.payment.evidence}",
                            );
                          },
                          child: SizedBox(
                            width: 300,
                            child: Image.network(
                              "$imageSPP/${widget.payment.evidence}",
                            ),
                          ),
                        ),
                    SizedBox(height: 10),
                    SizedBox(height: 10),
                    !widget.payment.statusConfirm &&
                            widget.payment.statusPayment
                        ? ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                          ),
                          onPressed: () async {
                            bool? confirm = await confirmForPayment(context);
                            if (confirm!) {
                              await handleSubmit();
                            }
                          },
                          label: Text("Konfirmasi Pembayaran"),
                          icon:
                              isLoad
                                  ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  )
                                  : Icon(Icons.check_box, color: Colors.white),
                        )
                        : SizedBox(height: 10),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
