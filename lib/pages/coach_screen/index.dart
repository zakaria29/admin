import 'package:admin/models/coach_model.dart';
import 'package:admin/pages/dashboard_screen/index.dart';
import 'package:admin/pages/detail_coach_screen/index.dart';
import 'package:admin/services/coach_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:admin/utils/global.dart';
import 'package:flutter/material.dart';

class CoachsScreen extends StatefulWidget {
  const CoachsScreen({super.key});

  @override
  State<CoachsScreen> createState() => _CoachsScreenState();
}

class _CoachsScreenState extends State<CoachsScreen> {
  List<Coach> coachs = [];
  bool isLoad = true;
  TextEditingController search = TextEditingController();
  String searchQuery = "";

  Future<void> fetchCoach() async {
    final String token = await AuthService.getToken() ?? "";
    final String clubId = await AuthService.getClubId() ?? "";
    final response = await CoachService.getCoachs(
      token: token,
      clubId: clubId,
      search: searchQuery != "" ? searchQuery : null,
    );
    setState(() {
      coachs = response;
      isLoad = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchCoach();
  }

  void handleBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => DashboardScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        leading: BackButton(onPressed: handleBack),
        title: Text("Data Pelatih"),
      ),
      backgroundColor: Colors.blue.shade500,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Data Pelatih",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: TextField(
                          style: TextStyle(fontSize: 16),
                          controller: search,
                          textInputAction:
                              TextInputAction.search, // Keyboard shows "Search"
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onSubmitted: (value) {
                            setState(() {
                              searchQuery = value;
                            });
                            fetchCoach();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Container(
                color: Colors.blue.shade50,
                padding: EdgeInsets.all(5),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height - 150,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child:
                            coachs.isEmpty
                                ? Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade300,
                                        blurRadius: 2,
                                        spreadRadius: 1,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    isLoad
                                        ? "Memuat data ..."
                                        : "Tidak ada pemain yang tersedia",
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey.shade800,
                                      fontSize: 14,
                                    ),
                                  ),
                                )
                                : ListView.builder(
                                  itemCount: coachs.length,
                                  shrinkWrap: true,
                                  itemBuilder: ((context, index) {
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: Colors.blue.shade100,
                                          ),
                                        ),
                                      ),
                                      child: ListTile(
                                        onTap: () {
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (context) =>
                                                      DetailCoachScreen(
                                                        coach: coachs[index],
                                                      ),
                                            ),
                                          );
                                        },
                                        leading:
                                            coachs[index].image == ""
                                                ? Container(
                                                  width: 50,
                                                  height: 50,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Icon(
                                                    Icons.person_pin,
                                                    color: Colors.blue.shade700,
                                                    size: 40,
                                                  ),
                                                )
                                                : Container(
                                                  width: 50,
                                                  height: 50,
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                        "$imageUser/${coachs[index].image}",
                                                      ),
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                        title: Text(
                                          "${coachs[index].firstname} ${coachs[index].lastname}",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              coachs[index].biography,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey.shade700,
                                              ),
                                            ),
                                            Text(
                                              "${coachs[index].club} ${coachs[index].categoryLevel}",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey.shade700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
