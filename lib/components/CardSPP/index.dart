import 'package:admin/models/payment_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/detail_payment_screen/index.dart';
import 'package:flutter/material.dart';

class CardSPP extends StatefulWidget {
  const CardSPP({
    super.key,
    required this.payment,
    required this.period,
    required this.player,
  });

  final Payment payment;
  final String period;
  final Player player;
  @override
  State<CardSPP> createState() => _CardSPPState();
}

class _CardSPPState extends State<CardSPP> {
  @override
  Widget build(BuildContext context) {
    Color selectedColor = Colors.grey.shade700;
    if (widget.payment.status == "belumbayar") {
      if (!widget.payment.payments[0].statusConfirm &&
          widget.payment.payments[0].statusPayment) {
        selectedColor = Colors.yellow.shade700;
      } else {
        selectedColor = Colors.red.shade700;
      }
    }
    if (widget.payment.status == "bayar") {
      selectedColor = Colors.green.shade700;
    }

    String getMonth(String period) {
      try {
        List<String> months = [
          "Jan",
          "Feb",
          "Mar",
          "Apr",
          "Mei",
          "Jun",
          "Jul",
          "Ags",
          "Sep",
          "Okt",
          "Nov",
          "Des",
        ];
        int monthNumber = int.parse(period.split("-").last);
        return months[monthNumber - 1];
      } catch (e) {
        return "";
      }
    }

    String getYear(String period) {
      try {
        return period.split("-").first;
      } catch (e) {
        return "";
      }
    }

    return GestureDetector(
      onTap: () {
        if (widget.payment.status != "belumwaktunya") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => PaymentDetails(
                    payment: widget.payment.payments[0],
                    periode:
                        "${getMonth(widget.period)} ${getYear(widget.period)}",
                    player: widget.player,
                  ),
            ),
          );
        }
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          color: selectedColor,
        ),
        child: Center(
          child: Text(
            getMonth(widget.period),
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
