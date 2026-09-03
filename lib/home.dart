import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0; //variable for selected index of BottomNavigationBar

  //list of icons for the pages to be displayed when a tab is selected in the BottomNavigationBar.
  static const List<Widget> _pages = <Widget>[
    Icon(
      Icons.notifications,
      size: 150,
    ),
    Icon(
      Icons.camera,
      size: 150,
    ),
    Icon(
      Icons.chat,
      size: 150,
    ),
  ];
    
  // This function is called when a tab is tapped in the BottomNavigationBar.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  
  // keeps the navigation bar persistent and allows switching between different pages based on the selected index.
  @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      appBar: AppBar(
        title: const Text('Facial Recognition Demo'),
      ),
      body: Center(
        child: _pages.elementAt(_selectedIndex)   
      ),
      bottomNavigationBar: BottomNavigationBar(

       // Navigation bar from: https://blog.logrocket.com/how-to-build-a-bottom-navigation-bar-in-flutter/
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lock),
            label: 'People',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex, //New
        onTap: _onItemTapped,         //New
      ),
    );
  }
}