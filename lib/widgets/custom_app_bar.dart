import 'package:campusbfmobile/screens/message_screen.dart';
import 'package:campusbfmobile/screens/notification_screen.dart';
import 'package:campusbfmobile/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final PreferredSizeWidget? bottom;

  const CustomAppBar({super.key, required this.title, this.bottom});

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),

      leading: Builder(
        builder: (context) {
          return IconButton(
            icon: FaIcon(FontAwesomeIcons.bars),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          );
        },
      ),

      // Boutons à droite
      actions: [
        IconButton(
          icon: FaIcon(FontAwesomeIcons.bell),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NotificationScreen()),
            );
          },
        ),
        IconButton(
          icon: FaIcon(FontAwesomeIcons.message),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MessageScreen()),
            );
          },
        ),
        IconButton(
          icon: FaIcon(FontAwesomeIcons.user),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          },
        ),
      ],
      bottom: bottom,
    );
  }
}
