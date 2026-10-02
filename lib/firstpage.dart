import 'package:flutter/material.dart';
import 'package:fyp_app/home.dart';
import 'package:fyp_app/people.dart';
import 'package:fyp_app/profile.dart';
import 'package:fyp_app/notifs.dart';

class FirstPage extends StatefulWidget {

  const FirstPage({super.key, required this.title});

  final String title;

  @override
  State<FirstPage> createState() => _FirstPageState();
}


class _FirstPageState extends State<FirstPage> {
  int _selectedIndex = 0; //variable for selected index of BottomNavigationBar

  //list of pages corresponding to the tab in botton nav bar
  static const List<Widget> _pages = <Widget>[
    HomePage("Home", title: 'Home'),
    NotifsPage("Notifications", title: 'Notifications'),
    PeoplePage("People", title: 'People'),
    ProfilePage("Profile", title: 'Profile')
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
        automaticallyImplyLeading: false, //removes back button from app bar
        title: const Text('Facial Recognition Security System'),
      ),
      body: Center(
        child: _pages.elementAt(_selectedIndex)   
      ),
      bottomNavigationBar: BottomNavigationBar(

       // Navigation bar from: https://blog.logrocket.com/how-to-build-a-bottom-navigation-bar-in-flutter/
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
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
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,         
      ),
    );
  }
}