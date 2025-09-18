import 'package:admin/components/CardFee/index.dart';
import 'package:admin/models/coach_model.dart';
import 'package:admin/models/salary_model.dart';
import 'package:flutter/material.dart';

class CoachSalary extends StatefulWidget {
  const CoachSalary({super.key, required this.salaries, required this.coach});
  final Map<String, Salary> salaries;
  final Coach coach;
  @override
  State<CoachSalary> createState() => _CoachSalaryState();
}

class _CoachSalaryState extends State<CoachSalary> {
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
              "Status Gaji Pelatih",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children:
                  widget.salaries.entries.map((salary) {
                    return CardFee(
                      salary: salary.value,
                      period: salary.key,
                      coach: widget.coach,
                    );
                  }).toList(),
            ),
            SizedBox(height: 20),
            Text("Keterangan", style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                SizedBox(height: 10),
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
                SizedBox(height: 10),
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
