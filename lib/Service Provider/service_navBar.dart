import 'package:flutter/material.dart';
import 'package:kaamchor/constant/color.dart';

import 'account/profile.dart';
import 'home/homepage.dart';
import 'job_apply/job_application.dart';
import 'map.dart';
import 'payments.dart';

class ServiceNavBar extends StatefulWidget {
  final String uuid;
  final String userType;

  const ServiceNavBar({super.key, required this.uuid, required this.userType});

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
      SpHomePage(userUuid: widget.uuid, userType: widget.userType),
      StaticMap(),
      Container(),
      Payments(
        userUuid: widget.uuid,
        userType: widget.userType,
        paymentId: '',
        totalAmount: 0,
        isSuccess: true,
      ),
      ServiceProfile(userUuid: widget.uuid, userType: widget.userType),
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
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: appBarColor,
          primaryColor: Colors.white,
        ),
        child: BottomNavigationBar(
          currentIndex: _pageIndex,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.white70,
          onTap: (int index) {
            if (index == 2) {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => JobApplication(
                  userUuid: widget.uuid,
                ),
              ));
            } else {
              setState(() {
                _pageIndex = index;
              });
              _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          },
          items: <BottomNavigationBarItem>[
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              label: 'Maps',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.teal,
                ),
                child: Center(
                  child: Icon(
                    Icons.add,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ),
              label: 'Job Application',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.payment),
              label: 'Payments',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
