import 'package:campusbfmobile/screens/auth_screen.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    // return StreamBuilder<User?>(
    //   // Désigne la page à afficher selon l'état de l'authentification
    //   stream: auth.authStateChanges(),
    //   builder: (context, snapshot) {
    //     final home = snapshot.hasData ? HomePage() : LandingPage();
    //     return MaterialApp(home: home);
    //   },
    // );
    return MaterialApp(home: AuthScreen());
  }
}
