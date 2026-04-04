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
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: const MainDrawer(),
        appBar: CustomAppBar(
          title: "Encadrement",
          bottom: const TabBar(
            tabs: [
              Tab(text: "Enseignants"),
              Tab(text: "Répétiteurs"),
              Tab(text: "Mentors"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            Center(child: Text("Enseignants")),
            Center(child: Text("Répétiteurs")),
            Center(child: Text("Mentors")),
          ],
        ),
      ),
    );
  }
}
