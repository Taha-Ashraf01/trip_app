import 'package:flutter/material.dart';
import 'budget.dart';
import 'home.dart';
import 'itinerary.dart';
import 'profile.dart';
import 'trips.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentIndex = 0;

  List<Widget> screens = [
    Home(),
    Trips(),
    Itinerary(),
    Budget(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex], // 👈 دي أهم نقطة

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        backgroundColor: Colors.blue,      // لون الخلفية
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,    // لون الأيقونة المختارة
        unselectedItemColor: Colors.black,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.flight),label: "Trips"),
          BottomNavigationBarItem(icon: Icon(Icons.schedule),label: "Plan"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet),label: "Budget"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
        ],
      ),
    );
  }
}
