import 'package:admin/models/coach_model.dart';
import 'package:admin/models/salary_model.dart';
import 'package:admin/pages/detail_salary_screen/index.dart';
import 'package:flutter/material.dart';

class CardFee extends StatefulWidget {
  const CardFee({
    super.key,
    required this.salary,
    required this.period,
    required this.coach,
  });
  final Salary salary;
  final String period;
  final Coach coach;
  @override
  State<CardFee> createState() => _CardFeeState();
}

class _CardFeeState extends State<CardFee> {
  @override
  Widget build(BuildContext context) {
    Color selectedColor = Colors.grey.shade700;
    if (widget.salary.status == "belumbayar") {
      selectedColor = Colors.red.shade700;
    }
    if (widget.salary.status == "bayar") {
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
        if (widget.salary.status != "belumwaktunya") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => SalaryDetails(
                    salary: widget.salary.payments[0],
                    periode:
                        "${getMonth(widget.period)} ${getYear(widget.period)}",
                    coach: widget.coach,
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
