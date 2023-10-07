import 'package:flutter/material.dart';

import '../catgeory filter/category_filter_page.dart';
import 'category_items_list.dart';

class CategoryItemUI extends StatelessWidget {
  final CategoryItemList category;
  final String uuid;

  const CategoryItemUI({
    super.key,
    required this.category,
    required this.uuid,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CategoryFilterPage(
                    categoryId: category.id,
                    title: category.title,
                    uuid: uuid,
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
    );
  }
}
