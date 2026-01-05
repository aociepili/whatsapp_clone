import 'package:flutter/material.dart';
import 'package:whatsapp/pages/actus.dart';
import 'package:whatsapp/pages/communautes.dart';
import 'package:whatsapp/pages/appel.dart';
import 'package:whatsapp/pages/discussion.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  int pageIndex = 0;
  final List pages = [
    DiscussionPage(),
    ActusPage(),
    CommunautePage(),
    AppelPage(),
  ];
  @override
  Widget build(BuildContext context) {
    String msg = "WhatsApp";
    return Scaffold(
      appBar: AppBar(title: Text(msg), elevation: 12),
      body: pages[pageIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey, width: 0.2)),
        ),
        child: NavigationBar(
          selectedIndex: pageIndex,
          onDestinationSelected: (int index) {
            setState(() {
              pageIndex = index;
            });
          },
          backgroundColor: Colors.white,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.message),
              label: "Discussions",
            ),
            NavigationDestination(
              icon: Icon(Icons.donut_large),
              label: "Actus",
            ),
            NavigationDestination(
              icon: Icon(Icons.people),
              label: "Communautes",
            ),
            NavigationDestination(icon: Icon(Icons.call), label: "Appels"),
          ],
        ),
      ),
    );
  }
}
