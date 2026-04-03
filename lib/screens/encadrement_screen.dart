import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class EncadrementScreen extends StatefulWidget {
  const EncadrementScreen({super.key});

  @override
  State<EncadrementScreen> createState() => _EncadrementScreenState();
}

class _EncadrementScreenState extends State<EncadrementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "Encadrement",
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

      body: const Center(child: Text("Encadrement")),
    );
  }
}
