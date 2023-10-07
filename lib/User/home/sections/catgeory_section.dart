import 'package:flutter/material.dart';

import '../../category/category items/category_items_list.dart';
import '../../category/category items/category_items_ui.dart';

class CategorySection extends StatelessWidget {
  final String uuid;
  final Function(int) onPageChange;

  const CategorySection({
    Key? key,
    required this.uuid,
    required this.onPageChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                  onPageChange(2);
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
                return CategoryItemUI(
                  category: category,
                  uuid: uuid,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
