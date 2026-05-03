import 'package:flutter/material.dart';
import 'package:triporg/bottomnav.dart';
import 'package:triporg/budget.dart';
import 'package:triporg/itinerary.dart';
import 'package:triporg/LoginScreen.dart';
import 'package:triporg/profile.dart';
import 'package:triporg/trips.dart';
import 'package:triporg/home.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) {
          return LoginScreen();
        },
        '/home': (context) {
          return Home();
        },
        '/budget': (context) {
          return Itinerary();
        },
        '/itinerary': (context) {
          return Budget();
        },

        '/profile': (context) {
          return Profile();
        },
        '/trips': (context) {
          return Trips();
        },
        '/bottomnav': (context) {
          return Bottomnav();
        },
      },

    )
  );

}
