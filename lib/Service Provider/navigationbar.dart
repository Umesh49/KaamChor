import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';

import '../constant/color.dart';
import 'account/profile.dart';
import 'home/bookings.dart';
import 'home/homepage.dart';
import 'payments.dart';

class ServiceNavBar extends StatefulWidget {
  const ServiceNavBar({Key? key}) : super(key: key);

  @override
  State<ServiceNavBar> createState() => _ServiceNavBarState();
}

class _ServiceNavBarState extends State<ServiceNavBar> {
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
