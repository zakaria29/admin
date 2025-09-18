import 'dart:io';
import 'package:admin/components/Toast/index.dart';
import 'package:admin/models/category_model.dart';
import 'package:admin/models/nationality_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/dashboard_screen/index.dart';
import 'package:admin/pages/player_screen/index.dart';
import 'package:admin/services/category_service.dart';
import 'package:admin/services/nationality_service.dart';
import 'package:admin/services/player_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class FormPlayerScreen extends StatefulWidget {
  const FormPlayerScreen({super.key, this.selectedPlayer});
  final Player? selectedPlayer;
  @override
  State<FormPlayerScreen> createState() => _FormPlayerScreenState();
}

class _FormPlayerScreenState extends State<FormPlayerScreen> {
  final TextEditingController _namaDepan = TextEditingController();
  final TextEditingController _namaBelakang = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _dateOfBirth = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _bio = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _jerseyNumber = TextEditingController();
  String? selectedSquad;
  File? selectedFile;
  final _formKey = GlobalKey<FormState>();
  bool isLoad = false;
  String? gender;
  String? _nationalityId;
  String? _positionId;

  List<Category> optionSquad = [];
  List<PlayerPosition> optionPosition = [];
  List<Nationality> optionNationalities = [];

  List<String> optionGender = ["L", "P"];

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // Default date
      firstDate: DateTime(1970), // Earliest allowed date
      lastDate: DateTime(2100), // Latest allowed date
    );

    if (pickedDate != null) {
      setState(() {
        _dateOfBirth.text =
            "${pickedDate.toLocal()}".split(' ')[0]; // Format YYYY-MM-DD
      });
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

  Future<void> fetchSquad() async {
    String token = await AuthService.getToken() ?? "";
    List<Category> response = await CategoryService.getCategories(token: token);
    setState(() {
      optionSquad = response;
    });
  }

  Future<void> fetchPosition() async {
    String token = await AuthService.getToken() ?? "";
    List<PlayerPosition> response = await PlayerService.getPlayerPositions(
      token: token,
    );
    setState(() {
      optionPosition = response;
    });
  }

  Future<void> fetchNationality() async {
    String token = await AuthService.getToken() ?? "";
    List<Nationality> response = await NationalityService.getNationality(
      token: token,
    );
    setState(() {
      optionNationalities = response;
    });
  }

  void handleBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => DashboardScreen()),
      (route) => false,
    );
  }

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

  @override
  void initState() {
    super.initState();
    fetchSquad();
    fetchNationality();
    fetchPosition();
    if (widget.selectedPlayer != null) {
      _namaBelakang.text = widget.selectedPlayer?.lastname ?? "";
      _namaDepan.text = widget.selectedPlayer?.firstname ?? "";
      _phone.text = widget.selectedPlayer?.phone ?? "";
      _address.text = widget.selectedPlayer?.address ?? "";
      _bio.text = widget.selectedPlayer?.biography ?? "";
      _dateOfBirth.text =
          widget.selectedPlayer?.dateOfBirth == ""
              ? ""
              : formatDateTime(
                DateTime.parse(widget.selectedPlayer?.dateOfBirth ?? ""),
              );
      gender = widget.selectedPlayer?.gender ?? "";
      _positionId = widget.selectedPlayer?.positionId ?? "";
      _jerseyNumber.text = widget.selectedPlayer?.jerseyNumber ?? "";
      selectedSquad = widget.selectedPlayer?.categoryId ?? "";
    }
  }

  Future<void> handleSubmit() async {
    try {
      if (_formKey.currentState!.validate()) {
        setState(() {
          isLoad = true;
        });
        final Player player = Player(
          uuid: widget.selectedPlayer?.uuid ?? "",
          firstname: _namaDepan.text,
          lastname: _namaBelakang.text,
          phone: _phone.text,
          gender: gender ?? "",
          dateOfJoin:
              widget.selectedPlayer?.dateOfJoin ??
              DateFormat("yyyy-MM-dd").format(DateTime.now()),
          address: _address.text,
          biography: _bio.text,
          image: widget.selectedPlayer?.image ?? "",
          role: widget.selectedPlayer?.role ?? "",
          club: widget.selectedPlayer?.club ?? "",
          dateOfBirth: _dateOfBirth.text,
          category: widget.selectedPlayer?.category ?? "",
          categoryId: selectedSquad ?? "",
          categoryLevel: widget.selectedPlayer?.categoryLevel ?? "",
          age: widget.selectedPlayer?.age ?? 0,
          status: widget.selectedPlayer?.status ?? false,
          email: _email.text,
          password: _password.text,
          file: selectedFile,
          nationalityId: _nationalityId,
          appearance: widget.selectedPlayer?.appearance ?? "",
          goalsScore: widget.selectedPlayer?.goalsScore ?? "",
          nationality: widget.selectedPlayer?.nationality ?? "",
          nationalitySymbol: widget.selectedPlayer?.nationalitySymbol ?? "",
          position: widget.selectedPlayer?.position ?? "",
          positionId: _positionId,
          positionSymbol: widget.selectedPlayer?.positionSymbol ?? "",
          jerseyNumber: widget.selectedPlayer?.jerseyNumber ?? "",
        );
        final String token = await AuthService.getToken() ?? "";
        final String clubId = await AuthService.getClubId() ?? "";

        Map<String, dynamic> response = {};
        if (widget.selectedPlayer == null) {
          response = await PlayerService.createPlayer(
            token: token,
            player: player,
            clubId: clubId,
          );
        } else {
          response = await PlayerService.editPlayer(
            token: token,
            player: player,
            clubId: clubId,
          );
        }

        setState(() {
          isLoad = false;
        });
        if (response["success"] as bool) {
          ToastHelper.showSuccessToast(response["message"] as String);
          await Future.delayed(Duration(seconds: 2));
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => PlayersScreen()),
          );
        } else {
          ToastHelper.showErrorToast(response["message"] as String);
        }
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
        leading: BackButton(color: Colors.white, onPressed: handleBack),
        title: Text(
          widget.selectedPlayer == null
              ? "Tambah Data Pemain"
              : "Edit Data Pemain",
        ),
      ),
      backgroundColor: Colors.blue.shade500,
      body: Form(
        key: _formKey,
        child: Container(
          color: Colors.transparent,
          padding: EdgeInsets.all(15),
          child: Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.person, color: Colors.blue.shade500),
                      Text(
                        "Account",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Nama Depan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _namaDepan,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Nama depan harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Nama Belakang",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _namaBelakang,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Nama belakang harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Nomor Telepon",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _phone,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Nomor telepon harus diisi";
                      }
                      return null;
                    },
                  ),
                  widget.selectedPlayer == null
                      ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            "Email",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade500,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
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
                                  color: Colors.blue.shade500,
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
                          SizedBox(height: 10),
                          Text(
                            "Kata Sandi",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade500,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          TextFormField(
                            controller: _password,
                            obscureText: true,
                            decoration: InputDecoration(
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
                                  color: Colors.blue.shade500,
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
                        ],
                      )
                      : SizedBox(width: 10),
                  SizedBox(height: 20),
                  Divider(
                    color: Colors.grey.shade400,
                    endIndent: 5,
                    indent: 5,
                    thickness: 1,
                  ),
                  SizedBox(height: 20),
                  Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.person, color: Colors.blue.shade500),
                      Text(
                        "Data Diri",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Tanggal Lahir",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _dateOfBirth,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Tanggal lahir harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Gender",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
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
                        optionGender.map((item) {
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
                        gender = value;
                      });
                    },
                    value: gender,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Gender harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Alamat",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _address,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Alamat harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Bio",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: _bio,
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
                          color: Colors.blue.shade500,
                          width: 1,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Bio harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  Divider(
                    color: Colors.grey.shade400,
                    endIndent: 5,
                    indent: 5,
                    thickness: 1,
                  ),
                  SizedBox(height: 20),
                  Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.person, color: Colors.blue.shade500),
                      Text(
                        "Data Pelatih",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  widget.selectedPlayer == null
                      ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Kewarganegaraan",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade500,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                            ),
                            items:
                                optionNationalities.map((item) {
                                  return DropdownMenuItem(
                                    value: item.uuid,
                                    child: Row(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.radio_button_off_outlined),
                                        Text("${item.symbol} - ${item.name}"),
                                      ],
                                    ),
                                  );
                                }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _nationalityId = value;
                              });
                            },
                            value: _nationalityId,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Pilihan kewarganegaraan harus diisi";
                              }
                              return null;
                            },
                          ),
                          Text(
                            "Posisi Pemain",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade500,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                            ),
                            items:
                                optionPosition.map((item) {
                                  return DropdownMenuItem(
                                    value: item.uuid,
                                    child: Row(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.radio_button_off_outlined),
                                        Text("${item.symbol} - ${item.name}"),
                                      ],
                                    ),
                                  );
                                }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _positionId = value;
                              });
                            },
                            value: _positionId,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Posisi pemain harus diisi";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Nomor Punggung",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade500,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          TextFormField(
                            controller: _jerseyNumber,
                            decoration: InputDecoration(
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
                                  color: Colors.blue.shade500,
                                  width: 1,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Nomor punggung harus diisi";
                              }
                              return null;
                            },
                          ),
                        ],
                      )
                      : SizedBox(width: 10),
                  SizedBox(height: 10),
                  Text(
                    "Pilihan Skuad",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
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
                        optionSquad.map((item) {
                          return DropdownMenuItem(
                            value: item.uuid,
                            child: Row(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.radio_button_off_outlined),
                                Text(item.level),
                              ],
                            ),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedSquad = value;
                      });
                    },
                    value: selectedSquad,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Pilihan skuad harus diisi";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Foto Pemain",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade500,
                      fontSize: 16,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      selectedFile == null
                          ? widget.selectedPlayer == null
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
                              : Image.network(
                                "$imageUser/${widget.selectedPlayer?.image}",
                              )
                          : Image.file(
                            selectedFile!,
                            height: 160,
                            width: 160,
                            fit: BoxFit.cover,
                          ),
                      SizedBox(height: 10),
                      Row(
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
                    ],
                  ),
                  SizedBox(height: 20),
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
                          isLoad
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
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
