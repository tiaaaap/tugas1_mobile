import 'package:flutter/material.dart';
import 'package:tugas1_mobile/ui/screen/user.dart';
import 'package:tugas1_mobile/ui/screen/wishlist.dart';
import 'package:tugas1_mobile/ui/screen/beranda.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(fontSize: 30, fontWeight: FontWeight.bold,);
  static const List _screens = [
    beranda(),
    wishlist(),
    user(),

  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens.elementAt(_selectedIndex),bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home', backgroundColor: Colors.pinkAccent,),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'WishList', backgroundColor: Colors.pinkAccent,),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User', backgroundColor: Colors.pinkAccent,),
        ],
      currentIndex: _selectedIndex,
      selectedItemColor: Colors.pink,
      onTap: _onItemTapped,
    ),
    );
  }
}
