import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text("Categories"),
      ),
      body: GridView.count(
        crossAxisCount: 4,
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        padding: const EdgeInsets.all(16.0),
        children: const [
          CategoryItemWidget(
              title: 'AC Repair', imageAsset: 'assets/icons/ac.png'),
          CategoryItemWidget(
              title: 'Carpenter', imageAsset: 'assets/icons/carpenter.png'),
          CategoryItemWidget(
              title: 'Cleaning', imageAsset: 'assets/icons/cleaning.png'),
          CategoryItemWidget(
              title: 'Cooking', imageAsset: 'assets/icons/cooking.png'),
          CategoryItemWidget(
              title: 'Electrician', imageAsset: 'assets/icons/electrician.png'),
          CategoryItemWidget(
              title: 'Gardener', imageAsset: 'assets/icons/gardner.png'),
          CategoryItemWidget(
              title: 'Painter', imageAsset: 'assets/icons/painter.png'),
          CategoryItemWidget(
              title: 'Pandit', imageAsset: 'assets/icons/pandit.png'),
          CategoryItemWidget(
              title: 'Pest Control', imageAsset: 'assets/icons/pest.png'),
          CategoryItemWidget(
              title: 'Photography', imageAsset: 'assets/icons/photograph.png'),
          CategoryItemWidget(
              title: 'Plumber', imageAsset: 'assets/icons/plumbing.png'),
          CategoryItemWidget(
              title: 'Salon', imageAsset: 'assets/icons/saloon.png'),
          CategoryItemWidget(
              title: 'Sanitization',
              imageAsset: 'assets/icons/sanitization.png'),
          CategoryItemWidget(
              title: 'Security', imageAsset: 'assets/icons/security.png'),
          CategoryItemWidget(
              title: 'Tailor', imageAsset: 'assets/icons/tailor.png'),
          CategoryItemWidget(
              title: 'Vehicle Services',
              imageAsset: 'assets/icons/car_repair.png'),
          CategoryItemWidget(
              title: 'Nurse', imageAsset: 'assets/icons/nurse.png'),
          CategoryItemWidget(
              title: 'Maid', imageAsset: 'assets/icons/maid.png'),
        ],
      ),
    );
  }
}

class CategoryItemWidget extends StatelessWidget {
  final String title;
  final String imageAsset;

  const CategoryItemWidget({
    Key? key,
    required this.title,
    required this.imageAsset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.black,
                padding: EdgeInsets.zero,
              ),
              child: SizedBox(
                width: 80,
                height: 80,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 36,
                  child: Image.asset(
                    imageAsset,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
