import 'package:campusbfmobile/screens/communaute_screen.dart';
import 'package:campusbfmobile/screens/encadrement_screen.dart';
import 'package:campusbfmobile/screens/home_screen.dart';
import 'package:campusbfmobile/screens/marketplace_screen.dart';
import 'package:campusbfmobile/screens/motoride_screen.dart';
import 'package:campusbfmobile/screens/orientation_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainDrawer extends StatefulWidget {
  const MainDrawer({super.key});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green[700]),
            child: const Text(
              "Campus BF",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 25,
                color: Colors.white,
              ),
            ),
          ),

          // Accueil
          ListTile(
            leading: FaIcon(FontAwesomeIcons.house),
            title: Text("Accueil", style: TextStyle(fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
          ),

          // Marketplace
          ListTile(
            leading: FaIcon(FontAwesomeIcons.shop),
            title: Text("Marketplace", style: TextStyle(fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MarketplaceScreen()),
              );
            },
          ),

          // Communauté
          ListTile(
            leading: FaIcon(FontAwesomeIcons.peopleGroup),
            title: Text("Communauté", style: TextStyle(fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CommunauteScreen()),
              );
            },
          ),

          // Encadrement
          ListTile(
            leading: FaIcon(FontAwesomeIcons.chalkboardTeacher),
            title: Text("Encadrement", style: TextStyle(fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EncadrementScreen()),
              );
            },
          ),

          // MotoRide
          ListTile(
            leading: FaIcon(FontAwesomeIcons.motorcycle),
            title: Text("MotoRide", style: TextStyle(fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MotorideScreen()),
              );
            },
          ),

          // Orientation
          ListTile(
            leading: FaIcon(FontAwesomeIcons.compass),
            title: Text(
              "Orientation intelligente",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrientationScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
