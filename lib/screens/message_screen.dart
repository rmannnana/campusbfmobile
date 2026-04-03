import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "Messages",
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

      body: const Center(child: Text("Messages")),
    );
  }
}
