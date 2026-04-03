import 'package:campusbfmobile/widgets/custom_app_bar.dart';
import 'package:campusbfmobile/widgets/drawer.dart';
import 'package:flutter/material.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawer(),
      appBar: CustomAppBar(
        title: "Marketplace",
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

      body: const Center(child: Text("Marketplace")),
    );
  }
}
