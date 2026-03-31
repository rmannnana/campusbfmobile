import 'package:campusbfmobile/screens/home_screen.dart';
import 'package:campusbfmobile/screens/politique.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Logo de l'app, le titre et la description
              Column(
                children: [
                  Image(
                    image: AssetImage('assets/img/app_icon.png'),
                    height: 150,
                    width: 150,
                  ),
                  Text(
                    "Campus BF",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Un espace étudiant",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              /// Section Authentification
              SizedBox(
                width: 300,
                child: Column(
                  children: [
                    /// Tabbar Email Auth
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SizedBox(
                        width: 320,
                        height: 320,
                        child: DefaultTabController(
                          length: 2,
                          child: Column(
                            children: [
                              const TabBar(
                                tabs: [
                                  Tab(text: "Inscription"),
                                  Tab(text: "Connexion"),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Expanded(
                                child: TabBarView(
                                  children: [
                                    // Onglet Inscription
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        children: [
                                          TextField(
                                            decoration: const InputDecoration(
                                              labelText: "Email",
                                            ),
                                          ),
                                          TextField(
                                            obscureText: true,
                                            decoration: const InputDecoration(
                                              labelText: "Mot de passe",
                                            ),
                                          ),
                                          TextField(
                                            obscureText: true,
                                            decoration: const InputDecoration(
                                              labelText:
                                                  "Confirmer mot de passe",
                                            ),
                                          ),
                                          const Spacer(),

                                          /// Bouton Continuer Inscription email
                                          SizedBox(
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.red[900],
                                                foregroundColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 20,
                                                  vertical: 8,
                                                ),
                                              ),
                                              onPressed: () {},
                                              child: const Text(
                                                "Continuer",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Onglet Connexion
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        children: [
                                          TextField(
                                            decoration: const InputDecoration(
                                              labelText: "Email",
                                            ),
                                          ),
                                          TextField(
                                            obscureText: true,
                                            decoration: const InputDecoration(
                                              labelText: "Mot de passe",
                                            ),
                                          ),
                                          const Spacer(),

                                          /// Bouton Continuer connexion email
                                          SizedBox(
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.red[900],
                                                foregroundColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 20,
                                                  vertical: 8,
                                                ),
                                              ),
                                              onPressed: () {},
                                              child: const Text(
                                                "Continuer",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 40),

                    /// ou
                    Text(
                      "ou",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 30),

                    ///Bouton vendeur: d'authentification avec Google
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                      ),
                      onPressed: () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.google,
                          ), // Logo depuis font_awesome
                          SizedBox(width: 10),
                          Text(
                            "Continuer avec Google",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    //Bouton de la politique d'utilisation
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Politique()),
                        );
                      },
                      child: Text(
                        "Politique d'utilisation",
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
