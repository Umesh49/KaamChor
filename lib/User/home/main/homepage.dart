import 'package:flutter/material.dart';
import 'package:kaamchor/constant/color.dart';

import '../../../api/fetch_services.dart';
import '../../../constant/appbar.dart';
import '../../../model/ServiceModel.dart';
import '../sections/catgeory_section.dart';
import '../sections/popular_section.dart';
import '../sections/service_section.dart';

class UserHomePage extends StatefulWidget {
  final String uuid;
  final String userType;
  final Function(int) onPageChange;

  const UserHomePage({
    super.key,
    required this.userType,
    required this.uuid,
    required this.onPageChange,
  });

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  late Future<List<ServiceModel>> services;

  @override
  void initState() {
    super.initState();
    services = ServiceApi.fetchServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            const SliverAppBar(
              expandedHeight: 300.0,
              pinned: true,
              floating: true,
              backgroundColor: appBarColor,
              flexibleSpace: HeaderWidget(),
            ),
          ];
        },
        body: BodyWidget(
          services: services,
          uuid: widget.uuid,
          onPageChange: widget.onPageChange,
        ),
      ),
    );
  }
}

class HeaderWidget extends StatefulWidget {
  const HeaderWidget({super.key});

  @override
  State<HeaderWidget> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends State<HeaderWidget> {
  static const List<String> pageImages = [
    "assets/vector/car_wash.gif",
    "assets/vector/home_clean.gif",
    "assets/vector/ideas.gif",
    "assets/vector/maintain.gif",
    "assets/vector/comp_repair.gif",
  ];

  final PageController _pageController = PageController();
  int currentPageIndex = 0;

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
    return FlexibleSpaceBar(
      background: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.horizontal,
        itemCount: pageImages.length,
        onPageChanged: (int page) {},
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
      title: Text(
        'KaamChor',
        style: appBarTextStyle,
      ),
      centerTitle: true,
    );
  }
}

class BodyWidget extends StatefulWidget {
  final Future<List<ServiceModel>> services;
  final String uuid;
  final Function(int) onPageChange;

  const BodyWidget({
    super.key,
    required this.services,
    required this.uuid,
    required this.onPageChange,
  });

  @override
  State<BodyWidget> createState() => _BodyWidgetState();
}

class _BodyWidgetState extends State<BodyWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: [
        CategorySection(uuid: widget.uuid, onPageChange: widget.onPageChange),
        const Divider(
          height: 1,
          thickness: 1,
        ),
        ServiceSection(services: widget.services, uuid: widget.uuid),
        const Divider(),
        PopularSection(services: widget.services, uuid: widget.uuid),
      ],
    );
  }
}
