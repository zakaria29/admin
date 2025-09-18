import 'dart:io';

import 'package:admin/components/ImagePreview/index.dart';
import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/coach_model.dart';
import 'package:admin/models/salary_model.dart';
import 'package:admin/pages/detail_coach_screen/index.dart';
import 'package:admin/services/coach_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/formatter.dart';
import 'package:admin/utils/global.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SalaryDetails extends StatefulWidget {
  const SalaryDetails({
    super.key,
    required this.salary,
    required this.periode,
    required this.coach,
  });
  final SalaryModel salary;
  final String periode;
  final Coach coach;
  @override
  State<SalaryDetails> createState() => _SalaryDetailsState();
}

class _SalaryDetailsState extends State<SalaryDetails> {
  File? selectedFile;
  bool isLoad = false;

  Future<void> handleSubmit() async {
    try {
      if (selectedFile == null) {
        ToastHelper.showWarningToast("Anda belum memilih file");
        return;
      }
      setState(() {
        isLoad = true;
      });
      final String token = await AuthService.getToken() ?? "";
      final String uuid = widget.salary.uuid;
      final Map<String, dynamic> response = await CoachService.updateSalary(
        token: token,
        uuid: uuid,
        uploadedFile: selectedFile,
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
            builder: (context) => DetailCoachScreen(coach: widget.coach),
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

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null) {
      setState(() {
        selectedFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> _pickFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        selectedFile = File(photo.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        title: Text("Detail Gaji"),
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
                  "Detail Gaji Pelatih ${widget.periode}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                Divider(color: Colors.grey.shade500),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Nominal Gaji",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      Formatter.formatCurrency(widget.salary.amount),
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
                      widget.salary.statusPayment
                          ? "Terbayar"
                          : "Belum Dibayar",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color:
                            widget.salary.statusPayment
                                ? Colors.green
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
                      widget.salary.statusPayment
                          ? Formatter.formatDateTimeID(
                            DateTime.parse(widget.salary.paymentDate),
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
                    selectedFile == null
                        ? widget.salary.evidence == ""
                            ? Container(
                              width: 160,
                              height: 160,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade400,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              child: Icon(Icons.image),
                            )
                            : GestureDetector(
                              onTap: () {
                                ImagePreview.show(
                                  context,
                                  "$imageSalary/${widget.salary.evidence}",
                                );
                              },
                              child: SizedBox(
                                width: 300,
                                child: Image.network(
                                  "$imageSalary/${widget.salary.evidence}",
                                ),
                              ),
                            )
                        : Image.file(
                          selectedFile!,
                          height: 160,
                          width: 160,
                          fit: BoxFit.cover,
                        ),
                    SizedBox(height: 10),
                    widget.salary.statusPayment
                        ? SizedBox(height: 10)
                        : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 5,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _pickFile,
                              label: Text("From File"),
                              icon: Icon(Icons.upload_file),
                            ),
                            ElevatedButton.icon(
                              onPressed: _pickFromCamera,
                              label: Text("From Camera"),
                              icon: Icon(Icons.camera),
                            ),
                          ],
                        ),
                    SizedBox(height: 10),
                    selectedFile != null && !widget.salary.statusPayment
                        ? ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                          ),
                          onPressed: handleSubmit,
                          label: Text("Simpan"),
                          icon:
                              isLoad
                                  ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  )
                                  : Icon(Icons.save, color: Colors.white),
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
