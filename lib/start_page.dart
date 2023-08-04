import 'dart:async';

import 'package:flutter/material.dart';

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
      'imageUrl': 'assets/images/1.png',
    },
    {
      'title': "Fed up with searching for repair services?",
      'subtitle': "KaamChor has the solution for you!",
      'imageUrl': 'assets/images/2.jpg',
    },
    {
      'title': "No more rejections!",
      'subtitle': "Join KaamChor for guaranteed success!",
      'imageUrl': 'assets/images/3.jpg',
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
    return Scaffold(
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
                  fit: BoxFit.cover,
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _items[index]['title']!,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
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
          );
        },
      ),
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white60,
        ),
        child: IconButton(
            icon: const Image(
              image: AssetImage("assets/icons/right_arrow.png"),
              height: 50,
            ),
            onPressed: () {}),
      ),
    );
  }
}
