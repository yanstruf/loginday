import 'package:flutter/material.dart';
import 'package:ppkd_b4_sofy/login/home_screen.dart';
import 'package:ppkd_b4_sofy/tugas1_flutter.dart';
import 'package:ppkd_b4_sofy/tugas2_flutter-Sofyan/tugas2.dart';
import 'package:ppkd_b4_sofy/tugas5/tugas5_flutter.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;
  static final List<Widget> _widgetOptions = [
    // Text('Home Screen'),
    // Text('Search Screen'),
    // Text('Profile Screen'),
    HomeScreen(),
    Tugas2(),
    ScaffoldWidgetDay7(),
    StateDay12(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Navigation')),
      body: _widgetOptions[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
        ],
      ),
    );
  }
}
