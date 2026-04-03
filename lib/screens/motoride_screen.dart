import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class MotorideScreen extends StatefulWidget {
  const MotorideScreen({super.key});

  @override
  State<MotorideScreen> createState() => _MotorideScreenState();
}

class _MotorideScreenState extends State<MotorideScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "MotoRide",
        onFirstIconPressed: () {
          print("Notif");
        },
        onSecondIconPressed: () {
          print("Search");
        },
        onThirdIconPressed: () {
          print("More");
        },
      ),

      body: const Center(child: Text("MotoRide")),
    );
  }
}
