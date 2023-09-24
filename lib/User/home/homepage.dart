import 'package:flutter/material.dart';
import 'package:kaamchor/User/home/servicesCard.dart';
import 'package:kaamchor/constant/appbar.dart';

import 'featureCard.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({Key? key}) : super(key: key);

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  int currentPageIndex = 0;
  final PageController _pageController = PageController();

  List<String> pageImages = [
    "assets/vector/checkup.gif",
    "assets/vector/clean.gif",
    "assets/vector/repair.gif",
    "assets/vector/repair_guyz.gif",
  ];

  @override
  void initState() {
    super.initState();
    startAutoScroll();
  }

  void startAutoScroll() {
    Future.delayed(const Duration(seconds: 3), () {
      if (currentPageIndex < pageImages.length - 1) {
        currentPageIndex++;
      } else {
        currentPageIndex = 0;
      }
      _pageController.animateToPage(
        currentPageIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            leading: Container(),
            expandedHeight: 300,
            centerTitle: true,
            pinned: true,
            floating: true,
            flexibleSpace: Container(
              height: 300,
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.horizontal,
                itemCount: pageImages.length,
                onPageChanged: (int page) {
                  setState(() {
                    currentPageIndex = page;
                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(pageImages[index]),
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  );
                },
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black54,
                  ),
                  child: buildBell(context),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Categories",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            "View all",
                            style: TextStyle(
                              fontFamily: 'Serif',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Container(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categoryItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          return CategoryItemWidget(
                            title: categoryItems[index]['title'] ?? 'Category',
                            imageAsset: categoryItems[index]['imageAsset'],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Divider(height: 1, thickness: 1)),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Services",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          "View all",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Serif',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 250,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (BuildContext context, int index) {
                      return FeaturedCard(
                        title: 'Featured Service',
                        icon: Icons.star,
                        name: 'AC Repair',
                        rupees: '100',
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          const SliverToBoxAdapter(child: Divider(height: 1, thickness: 1)),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Services",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          "View all",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Serif',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Row(
                  children: [
                    ServicesCard(),
                    ServicesCard(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, String?>> categoryItems = [
  {'title': 'AC Repair', 'imageAsset': 'assets/icons/ac.png'},
  {'title': 'Carpenter', 'imageAsset': 'assets/icons/carpenter.png'},
  {'title': 'Cleaning', 'imageAsset': 'assets/icons/cleaning.png'},
  {'title': 'Cooking', 'imageAsset': 'assets/icons/cooking.png'},
  {'title': 'Electrician', 'imageAsset': 'assets/icons/electrician.png'},
  {'title': 'Gardener', 'imageAsset': 'assets/icons/gardner.png'},
];

class CategoryItemWidget extends StatelessWidget {
  final String? title;
  final String? imageAsset;

  const CategoryItemWidget({
    Key? key,
    this.title,
    this.imageAsset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(imageAsset!),
          ),
          const SizedBox(height: 8),
          Text(
            title ?? '',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ],
      ),
    );
  }
}
