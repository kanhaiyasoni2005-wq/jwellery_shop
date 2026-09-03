import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/api_fatch/presentation/screens/metal_screen.dart';
import 'package:jwellery_shop/features/bill_book/Screen/manage_khata.dart';
import 'package:jwellery_shop/features/home/presentation/screens/home_page.dart';

class Bottomnavigation extends StatefulWidget{
const Bottomnavigation({super.key});
@override
State<Bottomnavigation> createState() => _BottomnavigationState();
}
class _BottomnavigationState extends State<Bottomnavigation>{


  List<dynamic> _pages = [
  HomePage(),
  MetalScreen(),
  manage_khata(),
  ];

  int _selectedIntex = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
     bottomNavigationBar: BottomNavigationBar(
      onTap: (int index){
        setState(() {
          _selectedIntex = index;
        });
      },
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.track_changes),label: "Metal"),
        BottomNavigationBarItem(icon: Icon(Icons.add),label: "Create Khata"),

     ],),
     body:  _pages[_selectedIntex],

    );


  }
}
