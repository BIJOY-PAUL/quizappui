import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:quizappui/pages/book.dart';
import 'package:quizappui/pages/favorite.dart';
import 'package:quizappui/pages/home.dart';
import 'package:quizappui/pages/person.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int currentIndex = 0;

  late final List<Widget> pages;

  late Widget currentPage;
  late Home homePage;
  late Person personPage;
  late Book bookpage;
  late Favorite favoritepage;

  @override
  void initState() {
    homePage = Home();
    personPage = Person();
    bookpage = Book();
    favoritepage = Favorite();
    pages = [homePage, bookpage, favoritepage, personPage];

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65.0,
        backgroundColor: Colors.black,
        animationDuration: Duration(milliseconds: 500),

        onTap: (int index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          Icon(Icons.home, color: Colors.black, size: 30.0),
          Icon(Icons.favorite, color: Colors.black, size: 30.0),
          Icon(Icons.book, color: Colors.black, size: 30.0),

          Icon(Icons.person, color: Colors.black, size: 30.0),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}
