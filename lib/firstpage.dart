import 'package:flutter/material.dart';
import 'package:fyp_app/pages/home.dart';
import 'package:fyp_app/pages/people.dart';
import 'package:fyp_app/pages/profile.dart';
import 'package:fyp_app/pages/notifs.dart';
import 'package:google_fonts/google_fonts.dart';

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
        // Font style from: https://stackoverflow.com/questions/64145307/full-list-of-font-families-provided-with-flutter 
        title: Text('Facial Recognition Security System', 
        style: GoogleFonts.raleway(color: Color.fromARGB(255, 193, 230, 255), fontWeight: FontWeight.bold, fontSize: 30)),
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Center(
        child: _pages.elementAt(_selectedIndex)   
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
       // Navigation bar from: https://blog.logrocket.com/how-to-build-a-bottom-navigation-bar-in-flutter/
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Color.fromARGB(255, 41, 100, 139)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications, color: Color.fromARGB(255, 41, 100, 139)),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lock, color: Color.fromARGB(255, 41, 100, 139)),
            label: 'People',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Color.fromARGB(255, 41, 100, 139)),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,         
      ),
    );
  }
}