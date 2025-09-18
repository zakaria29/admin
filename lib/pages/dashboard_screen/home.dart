import 'package:admin/models/admin_model.dart';
import 'package:admin/models/coach_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/pages/add_coach_screen/index.dart';
import 'package:admin/pages/add_player_screen/index.dart';
import 'package:admin/pages/add_training_screen/index.dart';
import 'package:admin/pages/coach_screen/index.dart';
import 'package:admin/pages/dashboard_screen/components/card_button.dart';
import 'package:admin/pages/dashboard_screen/components/card_info.dart';
import 'package:admin/pages/player_screen/index.dart';
import 'package:admin/services/coach_service.dart';
import 'package:admin/services/player_service.dart';
import 'package:admin/utils/auth_service.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key, this.admin});
  final Admin? admin;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Player> players = [];
  List<Coach> coachs = [];
  Future<void> fetchUser() async {
    final String token = await AuthService.getToken() ?? "";
    final String clubId = await AuthService.getClubId() ?? "";
    final responsePlayer = await PlayerService.getPlayers(
      token: token,
      clubId: clubId,
    );
    final responseCoach = await CoachService.getCoachs(
      token: token,
      clubId: clubId,
    );
    setState(() {
      players = responsePlayer;
      coachs = responseCoach;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "Total User",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            // spacing: 20,
            children: [
              CardInfo(
                label: "Total Pemain",
                icon: Icons.person,
                count: players.length,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PlayersScreen()),
                  );
                },
              ),
              CardInfo(
                label: "Total Pelatih",
                icon: Icons.person,
                count: coachs.length,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CoachsScreen()),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 30),
          Text(
            "Tambah User",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            // spacing: 20,
            children: [
              CardButton(
                label: "Tambah Pemain",
                icon: Icons.add,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FormPlayerScreen()),
                  );
                },
              ),
              CardButton(
                label: "Tambah Pelatih",
                icon: Icons.add,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FormCoachScreen()),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 30),
          Text(
            "Tambah Latihan",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            // spacing: 20,
            children: [
              CardButton(
                label: "Tambah Latihan",
                icon: Icons.add,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormTrainingScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
