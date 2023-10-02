import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/payments.dart';
import 'package:kaamchor/User/accounts/user_profile.dart';
import 'package:kaamchor/User/user_bookingStatus/bookings.dart';

import 'category/category.dart';
import 'home/homepage.dart';

class UserNavBar extends StatefulWidget {
  final String userUuid;
  final String userType;

  const UserNavBar({
    Key? key,
    required this.userUuid,
    required this.userType,
  }) : super(key: key);

  @override
  State<UserNavBar> createState() => _UserNavBarState();
}

class _UserNavBarState extends State<UserNavBar> {
  int _pageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _pageIndex);
  }

  void handlePageChange(int index) {
    setState(() {
      _pageIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      UserHomePage(
        userUuid: widget.userUuid,
        userType: widget.userType,
        onPageChange: handlePageChange,
      ),
      UserBooking(
        userUuid: widget.userUuid,
        userType: widget.userType,
      ),
      CategoryPage(
        userUuid: widget.userUuid,
        userType: widget.userType,
      ),
      Payments(userUuid: widget.userUuid, userType: widget.userType),
      UserProfile(
        userUuid: widget.userUuid,
        userType: widget.userType,
      ),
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
            activeColor: Colors.teal,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.book),
            title: const Text('Bookings'),
            activeColor: Colors.teal,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.category_outlined),
            title: const Text('Categories'),
            activeColor: Colors.teal,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.payment),
            title: const Text('Payments'),
            activeColor: Colors.teal,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.person),
            title: const Text('Account'),
            activeColor: Colors.teal,
            inactiveColor: Colors.grey,
          ),
        ],
        backgroundColor: Colors.white,
        showElevation: true,
        itemCornerRadius: 24,
        curve: Curves.easeInOut,
        iconSize: 24,
      ),
    );
  }
}
