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
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: const MainDrawer(),
        appBar: CustomAppBar(
          title: "Marketplace",
          bottom: const TabBar(
            tabs: [
              Tab(text: "Documents"),
              Tab(text: "Divers"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            Center(child: Text("Documents")),
            Center(child: Text("Divers")),
          ],
        ),
      ),
    );
  }
}
