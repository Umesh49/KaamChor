import 'package:flutter/material.dart';
import 'package:kaamchor/User/category/category_filter.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import 'category_items.dart';

class CategoryPage extends StatelessWidget {
  final String userUuid;
  final String userType;

  const CategoryPage({
    super.key,
    required this.userUuid,
    required this.userType,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: buildCategoryGridView(),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text(
        "Categories",
        style: appBarTextStyle,
      ),
      centerTitle: true,
      backgroundColor: appBarColor,
    );
  }

  GridView buildCategoryGridView() {
    return GridView.builder(
      scrollDirection: Axis.vertical,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
      ),
      itemCount: categories.length,
      itemBuilder: (BuildContext context, int index) {
        final category = categories[index];
        return CategoryItemWidget(
          category: category,
        );
      },
    );
  }
}

class CategoryItemWidget extends StatelessWidget {
  final CategoryItem category;

  const CategoryItemWidget({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CategoryFilter(
                      categoryId: category.id,
                      title: category.title,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.black,
                padding: EdgeInsets.zero,
              ),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 60,
                child: Image.asset(
                  category.imageAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            category.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontFamily: 'Serif',
            ),
          ),
        ],
      ),
    );
  }
}
