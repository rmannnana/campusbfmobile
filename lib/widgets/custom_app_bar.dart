import 'package:campusbfmobile/screens/message_screen.dart';
import 'package:campusbfmobile/screens/notification_screen.dart';
import 'package:campusbfmobile/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onFirstIconPressed;
  final VoidCallback? onSecondIconPressed;
  final VoidCallback? onThirdIconPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onFirstIconPressed,
    this.onSecondIconPressed,
    this.onThirdIconPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyle(fontSize: 24)),

      // Bouton menu (ouvre le Drawer)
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
    );
  }
}
