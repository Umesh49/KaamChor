import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kaamchor/static%20start%20pages/selectionPage.dart';

class StartPage extends StatefulWidget {
  const StartPage({Key? key}) : super(key: key);

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final PageController _pageController = PageController();
  late Timer _timer;

  final List<Map<String, String>> _items = [
    {
      'title': "Welcome to KaamChor",
      'subtitle': "Discover the ultimate app for repair services",
      'imageUrl': 'assets/vector/checkup.gif',
    },
    {
      'title': "Fed up with searching for repair services?",
      'subtitle': "KaamChor has the solution for you!",
      'imageUrl': 'assets/vector/clean.gif',
    },
    {
      'title': "No more rejections!",
      'subtitle': "Join KaamChor for guaranteed success!",
      'imageUrl': 'assets/vector/repair_guyz.gif',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        int nextPage = _pageController.page!.round() + 1;
        if (nextPage >= _items.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.linear,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const buttonColor = Color(0xFF86EDC2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        controller: _pageController,
        itemCount: _items.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(_items[index]['imageUrl']!),
                  fit: BoxFit.fitWidth,
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 130.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      _items[index]['title']!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        shadows: [
                          Shadow(
                            offset: const Offset(2.0, 2.0),
                            blurRadius: 6.0,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      _items[index]['subtitle']!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'Serif',
                        color: Colors.black,
                        shadows: [
                          Shadow(
                            offset: const Offset(2.0, 2.0),
                            blurRadius: 6.0,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: Container(
        width: 70.0,
        height: 70.0,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: buttonColor,
        ),
        child: IconButton(
          icon: const Icon(
            Icons.arrow_forward_outlined,
            size: 35,
          ),
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const SelectionPage(),
              ),
            );
          },
          color: Colors.white,
        ),
      ),
    );
  }
}
