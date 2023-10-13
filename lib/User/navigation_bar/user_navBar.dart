import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:kaamchor/User/user_bookingStatus/bookings.dart';

import '../../Service Provider/payments.dart';
import '../category/main/category_main_page.dart';
import '../home/main/homepage.dart';
import '../profile_account/main/user_profile.dart';

class UserNavBar extends StatefulWidget {
  final String uuid;
  final String userType;

  const UserNavBar({
    Key? key,
    required this.uuid,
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
        uuid: widget.uuid,
        userType: widget.userType,
        onPageChange: handlePageChange,
      ),
      UserBooking(
        userUuid: widget.uuid,
        userType: widget.userType,
      ),
      Categories(
        uuid: widget.uuid,
      ),
      Payments(
        userUuid: widget.uuid,
        userType: widget.userType,
      ),
      UserProfile(
        uuid: widget.uuid,
        userType: widget.userType,
      ),
    ];

    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: handlePageChange,
        children: pages,
      ),
      bottomNavigationBar: BottomNavyBar(
        selectedIndex: _pageIndex,
        onItemSelected: (int index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: [
          _buildNavItem(Icons.home, 'Home', Colors.teal, Colors.grey),
          _buildNavItem(Icons.book, 'Booking', Colors.teal, Colors.grey),
          _buildNavItem(
              Icons.category_outlined, 'Categories', Colors.teal, Colors.grey),
          _buildNavItem(Icons.payment, 'Payments', Colors.teal, Colors.grey),
          _buildNavItem(Icons.person, 'Account', Colors.teal, Colors.grey),
        ],
        backgroundColor: Colors.white,
        showElevation: true,
        itemCornerRadius: 12,
        curve: Curves.easeInOut,
        iconSize: 28,
      ),
    );
  }

  BottomNavyBarItem _buildNavItem(
      IconData icon, String title, Color activeColor, Color inactiveColor) {
    return BottomNavyBarItem(
      icon: Icon(icon),
      title: Text(title),
      activeColor: activeColor,
      inactiveColor: inactiveColor,
    );
  }
}
