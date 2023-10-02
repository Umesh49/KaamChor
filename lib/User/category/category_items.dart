class CategoryItem {
  final String title;
  final String imageAsset;
  final int id;

  CategoryItem({
    required this.title,
    required this.imageAsset,
    required this.id,
  });
}

final List<CategoryItem> categories = [
  CategoryItem(
      title: 'Air Conditioner', imageAsset: 'assets/icons/ac.png', id: 1),
  CategoryItem(
      title: 'Carpenter', imageAsset: 'assets/icons/carpenter.png', id: 2),
  CategoryItem(
      title: 'Cleaning', imageAsset: 'assets/icons/cleaning.png', id: 3),
  CategoryItem(title: 'Cooking', imageAsset: 'assets/icons/cooking.png', id: 4),
  CategoryItem(
      title: 'Electrician', imageAsset: 'assets/icons/electrician.png', id: 5),
  CategoryItem(
      title: 'Gardener', imageAsset: 'assets/icons/gardner.png', id: 6),
  CategoryItem(title: 'Painter', imageAsset: 'assets/icons/painter.png', id: 7),
  CategoryItem(title: 'Pandit', imageAsset: 'assets/icons/pandit.png', id: 8),
  CategoryItem(
      title: 'Pest Control', imageAsset: 'assets/icons/pest.png', id: 9),
  CategoryItem(
      title: 'Photography', imageAsset: 'assets/icons/photograph.png', id: 10),
  CategoryItem(
      title: 'Plumber', imageAsset: 'assets/icons/plumbing.png', id: 11),
  CategoryItem(title: 'Salon', imageAsset: 'assets/icons/saloon.png', id: 12),
  CategoryItem(
      title: 'Sanitization',
      imageAsset: 'assets/icons/sanitization.png',
      id: 13),
  CategoryItem(
      title: 'Security', imageAsset: 'assets/icons/security.png', id: 14),
  CategoryItem(title: 'Tailor', imageAsset: 'assets/icons/tailor.png', id: 15),
  CategoryItem(
      title: 'Vehicle Services',
      imageAsset: 'assets/icons/car_repair.png',
      id: 16),
  CategoryItem(title: 'Nurse', imageAsset: 'assets/icons/nurse.png', id: 17),
  CategoryItem(title: 'Maid', imageAsset: 'assets/icons/maid.png', id: 18),
];
