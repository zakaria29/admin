import 'package:admin/components/CardSPP/index.dart';
import 'package:admin/models/payment_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:flutter/material.dart';

class PlayerPayment extends StatefulWidget {
  const PlayerPayment({
    super.key,
    required this.payments,
    required this.player,
  });
  final Map<String, Payment> payments;
  final Player player;
  @override
  State<PlayerPayment> createState() => _PlayerPaymentState();
}

class _PlayerPaymentState extends State<PlayerPayment> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 15,
          children: [
            Text(
              "Status SPP Pemain",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // Text(jsonEncode(widget.payments)),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children:
                  widget.payments.entries.map((payment) {
                    return CardSPP(
                      payment: payment.value,
                      period: payment.key,
                      player: widget.player,
                    );
                  }).toList(),
            ),
            SizedBox(height: 20),
            Text("Keterangan", style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.green.shade600,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Sudah Dibayar",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.red.shade600,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Belum Dibayar",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.yellow.shade600,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Pending",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade600,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    Text(
                      "Belum Waktunya",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
