import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "Notifications",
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

      body: const Center(child: Text("Notifications")),
    );
  }
}
