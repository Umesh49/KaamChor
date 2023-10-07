import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../category items/category_items_list.dart';
import '../category items/category_items_ui.dart';

class Categories extends StatelessWidget {
  final String uuid;

  const Categories({
    super.key,
    required this.uuid,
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
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: CategoryItemUI(
            category: category,
            uuid: uuid,
          ),
        );
      },
    );
  }
}
