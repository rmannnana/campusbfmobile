import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class CommunauteScreen extends StatefulWidget {
  const CommunauteScreen({super.key});

  @override
  State<CommunauteScreen> createState() => _CommunauteScreenState();
}

class _CommunauteScreenState extends State<CommunauteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "Communauté",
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

      body: const Center(child: Text("Communauté")),
    );
  }
}
