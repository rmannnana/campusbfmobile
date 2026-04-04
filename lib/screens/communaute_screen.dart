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
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: const MainDrawer(),
        appBar: CustomAppBar(
          title: "Communauté",
          bottom: const TabBar(
            tabs: [
              Tab(text: "Publications"),
              Tab(text: "Évènements"),
              Tab(text: "Stages"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            Center(child: Text("Publications")),
            Center(child: Text("Évènements")),
            Center(child: Text("Stages")),
          ],
        ),
      ),
    );
  }
}
