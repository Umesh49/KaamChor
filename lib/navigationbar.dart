import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';

import 'Service Provider/account/profile.dart';
import 'Service Provider/home/bookings.dart';
import 'Service Provider/home/homepage.dart';
import 'Service Provider/payments.dart';
import 'constant/color.dart';

class NavBar extends StatefulWidget {
  const NavBar({Key? key}) : super(key: key);

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _pageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _pageIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const SpHomePage(),
      const ServiceBooking(),
      const Payments(),
      const ServiceProfile(),
    ];

    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: pages,
        onPageChanged: (int index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavyBar(
        selectedIndex: _pageIndex,
        onItemSelected: (int index) {
          setState(() {
            _pageIndex = index;
          });
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: [
          BottomNavyBarItem(
            icon: const Icon(Icons.home),
            title: const Text('Home'),
            activeColor: NavBarColor.activeColor,
            inactiveColor: NavBarColor.inactiveColor,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.book),
            title: const Text('Bookings'),
            activeColor: NavBarColor.activeColor,
            inactiveColor: NavBarColor.inactiveColor,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.payment),
            title: const Text('Payments'),
            activeColor: NavBarColor.activeColor,
            inactiveColor: NavBarColor.inactiveColor,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.person),
            title: const Text('Account'),
            activeColor: NavBarColor.activeColor,
            inactiveColor: NavBarColor.inactiveColor,
          ),
        ],
        backgroundColor: NavBarColor.navBgcolor,
        showElevation: true,
        itemCornerRadius: 24,
        curve: Curves.easeInOut,
        iconSize: 24,
      ),
    );
  }
}
