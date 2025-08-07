import 'package:animation_demo/align_animation.dart';
import 'package:animation_demo/gradient_animation.dart';
import 'package:animation_demo/home_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    MyHomePage(),
    AnimatedGradientColor(),
    AlignmentAnimation(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'List Animations',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.gradient),
            label: 'gradient Animations',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.animation_sharp),
            label: 'Bounce Animation',
          ),
        ],
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
