import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/view/sub_a_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_b_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_c_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_d_home_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const SubAHomeUi(),
    const SubBHomeUi(),
    const SubCHomeUi(),
    const SubDHomeUi(),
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
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Color.fromARGB(255, 48, 48, 116),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.directions_car), label: 'เดินทาง'),
          BottomNavigationBarItem(
              icon: Icon(Icons.warning), label: 'อุบัติเหตุ-เหตุฉุกเฉิน'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_balance), label: 'ธนาคาร'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'สาธารณูปโภค'),
        ],
      ),
    );
  }
}
