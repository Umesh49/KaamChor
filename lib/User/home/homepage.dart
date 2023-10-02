import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/User/home/popularCard.dart';
import 'package:kaamchor/User/home/servicesCard.dart';
import 'package:kaamchor/User/home/services_all.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../model/ServiceModel.dart';
import '../category/category.dart';
import '../category/category_items.dart';

class UserHomePage extends StatefulWidget {
  final String userUuid;
  final String userType;
  final Function(int) onPageChange;

  const UserHomePage({
    super.key,
    required this.userType,
    required this.userUuid,
    required this.onPageChange,
  });

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  final PageController _pageController = PageController();
  late Future<List<ServiceModel>> services;
  int currentPageIndex = 0;
  List<String> pageImages = [
    "assets/vector/car_wash.gif",
    "assets/vector/home_clean.gif",
    "assets/vector/ideas.gif",
    "assets/vector/maintain.gif",
    "assets/vector/comp_repair.gif",
  ];

  @override
  void initState() {
    super.initState();
    services = _fetchServices();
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

  Future<List<ServiceModel>> _fetchServices() async {
    const baseUrl = 'http://192.168.141.83:8000/api/services/';
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      final List<ServiceModel> serviceList =
          data.map((json) => ServiceModel.fromJson(json)).toList();
      serviceList.shuffle();
      return serviceList;
    } else {
      throw Exception('Failed to load services');
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 300.0,
              pinned: true,
              floating: true,
              backgroundColor: appBarColor,
              flexibleSpace: FlexibleSpaceBar(
                background: PageView.builder(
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
                    }),
                title: Text(
                  'KaamChor',
                  style: appBarTextStyle,
                ),
                centerTitle: true,
              ),
            ),
          ];
        },
        body: ListView(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          children: [
            Padding(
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
                        onTap: () {
                          setState(() {
                            widget.onPageChange(2);
                          });
                          _pageController.animateToPage(
                            2,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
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
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: 7,
                      itemBuilder: (BuildContext context, int index) {
                        final category = categories[index];
                        return CategoryItemWidget(category: category);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              height: 1,
              thickness: 1,
            ),
            Column(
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
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ServicesPage(),
                            ),
                          );
                        },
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
                FutureBuilder<List<ServiceModel>>(
                  future: services,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else if (!snapshot.hasData) {
                      return const Text('No data available');
                    } else {
                      final List<ServiceModel> serviceList = snapshot.data!;
                      return SizedBox(
                        height: 320,
                        child: GridView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: 6,
                          itemBuilder: (BuildContext context, int index) {
                            final service = serviceList[index];
                            return ServiceCard(service: service);
                          },
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  childAspectRatio: 20 / 17, crossAxisCount: 1),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Serif',
                    ),
                  ),
                ],
              ),
            ),
            FutureBuilder<List<ServiceModel>>(
              future: services,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (!snapshot.hasData) {
                  return const Text('No data available');
                } else {
                  final List<ServiceModel> serviceList = snapshot.data!;
                  return SizedBox(
                    height: 300, // Adjust this height as needed
                    child: GridView.builder(
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        final service = serviceList[index];
                        return PopularCard(
                          service: service,
                        );
                      },
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 20 / 27,
                        crossAxisCount: 2,
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
