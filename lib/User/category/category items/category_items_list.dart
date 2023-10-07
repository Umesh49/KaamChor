class CategoryItemList {
  final String title;
  final String imageAsset;
  final int id;

  CategoryItemList({
    required this.title,
    required this.imageAsset,
    required this.id,
  });
}

final List<CategoryItemList> categories = [
  CategoryItemList(
      title: 'Air Conditioner', imageAsset: 'assets/icons/ac.png', id: 1),
  CategoryItemList(
      title: 'Carpenter', imageAsset: 'assets/icons/carpenter.png', id: 2),
  CategoryItemList(
      title: 'Cleaning', imageAsset: 'assets/icons/cleaning.png', id: 3),
  CategoryItemList(
      title: 'Cooking', imageAsset: 'assets/icons/cooking.png', id: 4),
  CategoryItemList(
      title: 'Electrician', imageAsset: 'assets/icons/electrician.png', id: 5),
  CategoryItemList(
      title: 'Gardener', imageAsset: 'assets/icons/gardner.png', id: 6),
  CategoryItemList(
      title: 'Painter', imageAsset: 'assets/icons/painter.png', id: 7),
  CategoryItemList(
      title: 'Pandit', imageAsset: 'assets/icons/pandit.png', id: 8),
  CategoryItemList(
      title: 'Pest Control', imageAsset: 'assets/icons/pest.png', id: 9),
  CategoryItemList(
      title: 'Photography', imageAsset: 'assets/icons/photograph.png', id: 10),
  CategoryItemList(
      title: 'Plumber', imageAsset: 'assets/icons/plumbing.png', id: 11),
  CategoryItemList(
      title: 'Salon', imageAsset: 'assets/icons/saloon.png', id: 12),
  CategoryItemList(
      title: 'Sanitization',
      imageAsset: 'assets/icons/sanitization.png',
      id: 13),
  CategoryItemList(
      title: 'Security', imageAsset: 'assets/icons/security.png', id: 14),
  CategoryItemList(
      title: 'Tailor', imageAsset: 'assets/icons/tailor.png', id: 15),
  CategoryItemList(
      title: 'Vehicle Services',
      imageAsset: 'assets/icons/car_repair.png',
      id: 16),
  CategoryItemList(
      title: 'Nurse', imageAsset: 'assets/icons/nurse.png', id: 17),
  CategoryItemList(title: 'Maid', imageAsset: 'assets/icons/maid.png', id: 18),
];
