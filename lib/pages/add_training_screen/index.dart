import 'dart:io';

import 'package:admin/services/schedule_service.dart';
import 'package:admin/utils/global.dart';
import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/training_model.dart';
import 'package:admin/pages/dashboard_screen/index.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FormTrainingScreen extends StatefulWidget {
  const FormTrainingScreen({super.key, this.selectedSchedule});
  final Training? selectedSchedule;
  @override
  State<FormTrainingScreen> createState() => _FormTrainingScreenState();
}

class _FormTrainingScreenState extends State<FormTrainingScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaLatihan = TextEditingController();
  final TextEditingController _deskripsi = TextEditingController();
  final TextEditingController _repetisi = TextEditingController();
  String? _jenisLatihan;
  String? _kategori;
  String? _intensitas;
  final TextEditingController _totalPemain = TextEditingController();
  final TextEditingController _durasi = TextEditingController();
  final TextEditingController _waktu = TextEditingController();
  final TextEditingController _lokasi = TextEditingController();
  File? _selectedFile;
  XFile? selectedPhoto;
  bool isLoadSave = false;

  final List<String> jenisLatihan = ["Fisik", "Strategi", "Fitness"];
  final List<String> kategori = ["Low", "Medium", "High"];
  final List<String> intensitas = ["Low", "Medium", "High"];

  String formatDateTime(DateTime dateTime) {
    return "${dateTime.year}-${_twoDigits(dateTime.month)}-${_twoDigits(dateTime.day)} "
        "${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}:${_twoDigits(dateTime.second)}";
  }

  /// Helper function to add leading zero if needed
  String _twoDigits(int n) {
    return n.toString().padLeft(
      2,
      '0',
    ); // Ensures two-digit format (e.g., 01, 09)
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // Default date
      firstDate: DateTime(2020), // Earliest allowed date
      lastDate: DateTime(2100), // Latest allowed date
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          DateTime selectedTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
          _waktu.text = formatDateTime(selectedTime);
        });
      }
    }
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> _pickFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        _selectedFile = File(photo.path);
        selectedPhoto = photo;
      });
    }
  }

  void handleBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => DashboardScreen()),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.selectedSchedule != null) {
      _namaLatihan.text = widget.selectedSchedule?.name ?? "";
      _deskripsi.text = widget.selectedSchedule?.description ?? "";
      _lokasi.text = widget.selectedSchedule?.address ?? "";
      _repetisi.text = widget.selectedSchedule?.repitisi ?? "";
      _jenisLatihan = widget.selectedSchedule?.typeExercise;
      _kategori = widget.selectedSchedule?.type;
      _intensitas = widget.selectedSchedule?.intensity;
      _waktu.text = formatDateTime(
        DateTime.parse(widget.selectedSchedule?.training_schedule ?? ""),
      );
      _durasi.text = widget.selectedSchedule?.duration ?? "";
      _totalPemain.text = widget.selectedSchedule?.totalPlayers ?? "";
    }
  }

  Future<void> handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      try {
        setState(() {
          isLoadSave = true;
        });
        Training schedule = Training(
          name: _namaLatihan.text,
          description: _deskripsi.text,
          repitisi: _repetisi.text,
          duration: _durasi.text,
          address: _lokasi.text,
          totalPlayers: _totalPemain.text,
          coach: widget.selectedSchedule?.coach ?? "",
          intensity: _intensitas ?? "",
          typeExercise: _jenisLatihan ?? "",
          type: _kategori ?? "",
          club: widget.selectedSchedule?.club ?? "",
          image: widget.selectedSchedule?.image ?? "",
          createAt: "",
          updateAt: "",
          executionTime: "Pagi",
          training_schedule: _waktu.text,
          uuid: widget.selectedSchedule?.uuid ?? "",
          file: _selectedFile,
        );

        final String token = await AuthService.getToken() ?? "";
        final String clubId = await AuthService.getClubId() ?? "";
        final String coachId = await AuthService.getUserId() ?? "";
        final String categoryId = await AuthService.getCategoryId() ?? "";

        Map<String, dynamic> response = {};
        if (widget.selectedSchedule != null) {
          response = await ScheduleService.editSchedule(
            schedule: schedule,
            token: token,
            coachId: coachId,
            clubId: clubId,
            categoryId: categoryId,
          );
        } else {
          response = await ScheduleService.addSchedule(
            schedule: schedule,
            clubId: clubId,
            categoryId: categoryId,
            token: token,
            coachId: coachId,
          );
        }

        setState(() {
          isLoadSave = false;
        });
        if (response["success"] as bool) {
          ToastHelper.showSuccessToast(response["message"] as String);
          await Future.delayed(Duration(seconds: 2));
        } else {
          ToastHelper.showErrorToast(response["message"] as String);
        }
      } catch (e) {
        setState(() {
          isLoadSave = false;
        });
        ToastHelper.showErrorToast(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        leading: BackButton(onPressed: handleBack, color: Colors.white),
        title: Text(
          widget.selectedSchedule != null
              ? "Edit Jadwal Latihan"
              : "Tambah Jadwal Latihan",
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.blue.shade500),
        child: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.sports, color: Colors.blue.shade600),
                      Text(
                        "Latihan",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Nama Latihan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _namaLatihan,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Nama latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _deskripsi,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Deskripsi latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Lokasi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _lokasi,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Lokasi latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Repetisi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _repetisi,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Repetisi latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Jenis Latihan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  DropdownButtonFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                    ),
                    items:
                        jenisLatihan.map((item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Row(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.radio_button_off_outlined),
                                Text(item),
                              ],
                            ),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _jenisLatihan = value;
                      });
                    },
                    value: _jenisLatihan,
                    validator: (value) {
                      if (value == null) {
                        return "Jenis latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Kategori",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  DropdownButtonFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                    ),
                    items:
                        kategori.map((item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Row(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.radio_button_off_outlined),
                                Text(item),
                              ],
                            ),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _kategori = value;
                      });
                    },
                    value: _kategori,
                    validator: (value) {
                      if (value == null) {
                        return "Kategori latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Intensitas",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  DropdownButtonFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                    ),
                    items:
                        intensitas.map((item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Row(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.radio_button_off_outlined),
                                Text(item),
                              ],
                            ),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _intensitas = value;
                      });
                    },
                    value: _intensitas,
                    validator: (value) {
                      if (value == null) {
                        return "Intensitas latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Waktu Latihan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _waktu,
                    readOnly: true,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () => _selectDate(context),
                        icon: Icon(Icons.calendar_today),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Waktu latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Durasi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _durasi,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Durasi latihan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Total Pemain",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _totalPemain,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hoverColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Colors.blue.shade600,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Jumlah pemain harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Upload File",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          shape: BoxShape.rectangle,
                        ),
                        child:
                            _selectedFile == null
                                ? widget.selectedSchedule == null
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
                                    : widget.selectedSchedule!.image != ""
                                    ? Image.network(
                                      "$imageSchedule/${widget.selectedSchedule?.image}",
                                    )
                                    : Container(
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
                                : Image.file(
                                  _selectedFile!,
                                  height: 160,
                                  width: 160,
                                  fit: BoxFit.cover,
                                ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _pickFromCamera(),
                            icon: Icon(Icons.camera_alt),
                            label: Text("Camera"),
                          ),
                          SizedBox(width: 10),
                          ElevatedButton.icon(
                            onPressed: () => _pickFile(),
                            icon: Icon(Icons.photo),
                            label: Text("Gallery"),
                          ),
                        ],
                      ),
                    ],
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
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                      ),
                      onPressed: handleSubmit,
                      label: Text("Simpan"),
                      icon:
                          isLoadSave
                              ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                              : Icon(Icons.save, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
